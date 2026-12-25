import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../generate_type.dart';
import '../widgets/code_canvas.dart';
import '../widgets/code_preview.dart';

class BarcodeView extends StatefulWidget {
  const BarcodeView({super.key});

  @override
  State<BarcodeView> createState() => _BarcodeViewState();
}

class _BarcodeViewState extends State<BarcodeView> {
  final TextEditingController _controller = TextEditingController();

  GenerateType _type = GenerateType.dataMatrix;

  @override
  void initState() {
    super.initState();
    _controller.text = _type.sample;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  ({List<BarcodeElement> elements, Size design, String? error}) _render(AppLocalizations l10n) {
    final data = _controller.text;
    if (data.isEmpty) return (elements: const [], design: const Size(600, 600), error: null);
    if (!_type.carriesUnicode && data.codeUnits.any((unit) => unit > 127)) {
      return (elements: const [], design: const Size(600, 600), error: l10n.generateLatinOnly);
    }
    final design = Size(600, _type.isTwoDimensional ? 600 : 250);
    try {
      final elements = Barcode.fromType(_type.barcodeType).make(data, width: design.width, height: design.height).toList();
      return (elements: elements, design: design, error: null);
    } on BarcodeException {
      return (elements: const [], design: design, error: l10n.generateInvalid);
    }
  }

  void _selectType(GenerateType type) {
    setState(() {
      _type = type;
      _controller.text = type.sample;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final render = _render(l10n);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: GenerateType.symbologies.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final type = GenerateType.symbologies[index];
              return ChoiceChip(
                label: Text(type.label(l10n)),
                selected: type == _type,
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
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l10n.generateContent,
            border: const OutlineInputBorder(),
            errorText: render.error,
          ),
        ),
        const SizedBox(height: 20),
        CodePreview(
          preview: render.elements.isEmpty
              ? null
              : CodeCanvas(
                  elements: render.elements,
                  designSize: render.design,
                  twoDimensional: _type.isTwoDimensional,
                ),
          payload: render.elements.isEmpty ? null : _controller.text,
          fileName: 'ryovx-scan-${_type.name}',
        ),
        const SizedBox(height: 18),
        Text(l10n.generateNote, style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
      ],
    );
  }
}
