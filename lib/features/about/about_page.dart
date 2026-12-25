import 'package:flutter/material.dart';

import '../../core/app_info.dart';
import '../../core/platform/external_actions.dart';
import '../../l10n/app_localizations.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.14),
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                ),
                child: Icon(Icons.qr_code_scanner_rounded, color: scheme.primary, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppInfo.name, style: text.titleLarge),
                    Text(AppInfo.tagline, style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Text(l10n.aboutBody, style: text.bodyLarge),
          const SizedBox(height: 26),
          _InfoRow(label: l10n.aboutVersion, value: '${AppInfo.version} (${AppInfo.build})'),
          _InfoRow(label: l10n.aboutLicence, value: l10n.aboutLicenceValue),
          _InfoRow(label: 'Source', value: AppInfo.sourceUrl, link: true),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value, this.link = false});

  final String label;
  final String value;
  final bool link;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
          ),
          Expanded(
            child: link
                ? InkWell(
                    onTap: () => ExternalActions.open(Uri.parse(value)),
                    child: Text(
                      value,
                      style: text.bodyMedium?.copyWith(color: scheme.primary),
                    ),
                  )
                : Text(value, style: text.bodyMedium),
          ),
        ],
      ),
    );
  }
}
