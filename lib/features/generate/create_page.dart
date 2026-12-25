import 'package:flutter/material.dart';

import '../../app/scope.dart';
import '../../core/platform/system_bridge.dart';
import '../../l10n/app_localizations.dart';
import 'barcode/barcode_view.dart';
import 'qr/qr_view.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  int _index = 0;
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.generateTitle)),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: SegmentedButton<int>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: 0, label: Text(l10n.createQr), icon: const Icon(Icons.qr_code_2_rounded, size: 18)),
                  ButtonSegment(value: 1, label: Text(l10n.createBarcode), icon: const Icon(Icons.barcode_reader, size: 18)),
                ],
                selected: {_index},
                onSelectionChanged: (selection) => setState(() => _index = selection.first),
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _index,
                children: const [QrView(), BarcodeView()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
