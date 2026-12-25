import 'dart:io';
import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/platform/external_actions.dart';
import '../../../l10n/app_localizations.dart';
import 'code_canvas.dart';

class CodePreview extends StatefulWidget {
  const CodePreview({
    super.key,
    required this.elements,
    required this.designSize,
    required this.twoDimensional,
    required this.payload,
    required this.fileName,
  });

  final List<BarcodeElement> elements;
  final Size designSize;
  final bool twoDimensional;
  final String? payload;
  final String fileName;

  @override
  State<CodePreview> createState() => _CodePreviewState();
}

class _CodePreviewState extends State<CodePreview> {
  final GlobalKey _boundary = GlobalKey();

  Future<void> _share() async {
    final render = _boundary.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (render == null) return;
    final image = await render.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    if (bytes == null) return;
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/${widget.fileName}.png');
    await file.writeAsBytes(bytes.buffer.asUint8List());
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path, mimeType: 'image/png')], text: widget.payload ?? ''),
    );
  }

  Future<void> _copy() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await ExternalActions.copy(widget.payload ?? '');
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.actionCopied), duration: const Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final empty = widget.elements.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RepaintBoundary(
          key: _boundary,
          child: empty
              ? const SizedBox.shrink()
              : CodeCanvas(
                  elements: widget.elements,
                  designSize: widget.designSize,
                  twoDimensional: widget.twoDimensional,
                ),
        ),
        if (!empty) ...[
          const SizedBox(height: 20),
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
      ],
    );
  }
}
