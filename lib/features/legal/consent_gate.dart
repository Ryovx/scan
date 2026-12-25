import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'eula_page.dart';

class ConsentGate extends StatefulWidget {
  const ConsentGate({super.key, required this.onAccept});

  final VoidCallback onAccept;

  @override
  State<ConsentGate> createState() => _ConsentGateState();
}

class _ConsentGateState extends State<ConsentGate> {
  bool _read = false;
  bool _agreed = false;

  Future<void> _openLicence() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EulaPage(
          onReadToEnd: () {
            if (mounted) setState(() => _read = true);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
          children: [
            Icon(Icons.qr_code_scanner_rounded, size: 44, color: scheme.primary),
            const SizedBox(height: 20),
            Text(l10n.consentTitle, style: text.headlineSmall),
            const SizedBox(height: 10),
            Text(l10n.consentBody, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 26),
            Material(
              color: scheme.surfaceContainerHigh,
              borderRadius: const BorderRadius.all(Radius.circular(18)),
              child: InkWell(
                borderRadius: const BorderRadius.all(Radius.circular(18)),
                onTap: _openLicence,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
                  child: Row(
                    children: [
                      Icon(_read ? Icons.task_alt_rounded : Icons.description_outlined, color: scheme.primary),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.eulaTitle, style: text.titleSmall),
                            const SizedBox(height: 2),
                            Text(
                              _read ? l10n.consentReadDone : l10n.consentHint,
                              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            CheckboxListTile(
              value: _agreed,
              onChanged: _read ? (value) => setState(() => _agreed = value ?? false) : null,
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.consentAgree, style: text.bodyMedium),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _agreed ? widget.onAccept : null,
              child: Text(l10n.consentContinue),
            ),
          ],
        ),
      ),
    );
  }
}
