import 'package:flutter/material.dart';

import '../../../core/barcode/model/scan_payload.dart';
import '../../../l10n/app_localizations.dart';
import 'detail_panel.dart';

class WifiView extends StatefulWidget {
  const WifiView({super.key, required this.payload, required this.onOpenSettings});

  final WifiPayload payload;
  final VoidCallback onOpenSettings;

  @override
  State<WifiView> createState() => _WifiViewState();
}

class _WifiViewState extends State<WifiView> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final payload = widget.payload;
    final password = payload.password;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailPanel(
          children: [
            DetailRow(label: l10n.wifiNetwork, value: payload.ssid, mono: true),
            DetailRow(
              label: l10n.wifiSecurity,
              value: payload.security ?? l10n.wifiOpenNetwork,
              copyable: payload.security != null,
            ),
            if (password != null)
              DetailRow(
                label: l10n.wifiPassword,
                value: _revealed ? password : '•' * password.characters.length.clamp(8, 24),
                mono: true,
                copyable: false,
                trailing: IconButton(
                  tooltip: _revealed ? l10n.wifiHidePassword : l10n.wifiShowPassword,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(_revealed ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 20),
                  onPressed: () => setState(() => _revealed = !_revealed),
                ),
              ),
            if (payload.hidden)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    Icon(Icons.visibility_off_outlined, size: 18, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 8),
                    Text(l10n.wifiHidden, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        TextButton.icon(
          onPressed: widget.onOpenSettings,
          icon: const Icon(Icons.settings_outlined, size: 20),
          label: Text(l10n.wifiOpenSettings),
        ),
      ],
    );
  }
}
