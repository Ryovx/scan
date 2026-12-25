import 'dart:io';
import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/scope.dart';
import '../../core/platform/system_bridge.dart';
import '../../core/platform/external_actions.dart';
import '../../l10n/app_localizations.dart';
import 'generate_type.dart';
import 'widgets/code_canvas.dart';

class GeneratePage extends StatefulWidget {
  const GeneratePage({super.key});

  @override
  State<GeneratePage> createState() => _GeneratePageState();
}

class _GeneratePageState extends State<GeneratePage> {
  final GlobalKey _canvasKey = GlobalKey();
  final TextEditingController _controller = TextEditingController();

  GenerateType _type = GenerateType.qr;
  List<BarcodeElement> _elements = const [];
  Size _designSize = const Size(600, 600);
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller.text = _type.sample;
    _rebuild();
  }

  SystemBridge? _system;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _system = AppScope.of(context).system;
    _system?.setScreenBrightness(1);
  }

  @override
  void dispose() {
    _system?.setScreenBrightness(null);
    _controller.dispose();
    super.dispose();
  }

  void _rebuild() {
    final data = _controller.text;
    if (data.isEmpty) {
      setState(() {
        _elements = const [];
        _error = null;
      });
      return;
    }
    if (!_type.carriesUnicode && data.codeUnits.any((unit) => unit > 127)) {
      setState(() {
        _elements = const [];
        _error = AppLocalizations.of(context).generateLatinOnly;
      });
      return;
    }
    try {
      final barcode = Barcode.fromType(_type.barcodeType);
      final design = Size(600, _type.isTwoDimensional ? 600 : 250);
      final elements = barcode.make(data, width: design.width, height: design.height).toList();
      setState(() {
        _elements = elements;
        _designSize = design;
        _error = null;
      });
    } on BarcodeException {
      setState(() {
        _elements = const [];
        _error = AppLocalizations.of(context).generateInvalid;
      });
    }
  }

  void _selectType(GenerateType type) {
    setState(() {
      _type = type;
      _controller.text = type.sample;
    });
    _rebuild();
  }

  Future<void> _share() async {
    if (_elements.isEmpty) return;
    final boundary = _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    if (bytes == null) return;
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/ryovx-scan-${_type.name}.png');
    await file.writeAsBytes(bytes.buffer.asUint8List());
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path, mimeType: 'image/png')], text: _controller.text));
  }

  Future<void> _copy() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await ExternalActions.copy(_controller.text);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.actionCopied), duration: const Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.generateTitle)),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          children: [
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: GenerateType.values.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final type = GenerateType.values[index];
                  final selected = type == _type;
                  return ChoiceChip(
                    label: Text(type.label(l10n)),
                    selected: selected,
                    onSelected: (_) => _selectType(type),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _controller,
              keyboardType: _type.isNumeric ? TextInputType.number : TextInputType.text,
              inputFormatters: _type.isNumeric ? [FilteringTextInputFormatter.digitsOnly] : null,
              textDirection: _type.isNumeric ? TextDirection.ltr : null,
              onChanged: (_) => _rebuild(),
              decoration: InputDecoration(
                labelText: l10n.generateContent,
                border: const OutlineInputBorder(),
                errorText: _error,
              ),
            ),
            const SizedBox(height: 20),
            RepaintBoundary(
              key: _canvasKey,
              child: _elements.isEmpty
                  ? const SizedBox.shrink()
                  : CodeCanvas(elements: _elements, designSize: _designSize, twoDimensional: _type.isTwoDimensional),
            ),
            const SizedBox(height: 20),
            if (_elements.isNotEmpty) ...[
              FilledButton.icon(
                onPressed: _share,
                icon: const Icon(Icons.ios_share_rounded, size: 19),
                label: Text(l10n.generateShare),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _copy,
                icon: const Icon(Icons.copy_rounded, size: 19),
                label: Text(l10n.actionCopy),
              ),
            ],
            const SizedBox(height: 18),
            Text(
              l10n.generateNote,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
