import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/model/scan_payload.dart';
import '../../../l10n/app_localizations.dart';
import 'detail_panel.dart';

class LinkView extends StatelessWidget {
  const LinkView({super.key, required this.payload});

  final LinkPayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailPanel(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    payload.uri.host,
                    textAlign: TextAlign.start,
                    textDirection: TextDirection.ltr,
                    style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            DetailRow(label: l10n.linkAddress, value: payload.raw, mono: true),
          ],
        ),
        if (!payload.isSecure) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: scheme.error.withValues(alpha: 0.12),
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              border: Border.all(color: scheme.error.withValues(alpha: 0.4)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_open_rounded, size: 20, color: scheme.error),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(l10n.linkInsecure, style: text.bodyMedium?.copyWith(color: scheme.error)),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 14),
        Text(
          l10n.linkConfirmBody,
          style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// The question asked before leaving the app for a link.
Future<bool> confirmLink(BuildContext context, LinkPayload payload) async {
  final l10n = AppLocalizations.of(context);
  final text = Theme.of(context).textTheme;
  final scheme = Theme.of(context).colorScheme;

  final answer = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.linkConfirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            payload.uri.host,
            textAlign: TextAlign.start,
            textDirection: TextDirection.ltr,
            style: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            payload.raw,
            textAlign: TextAlign.start,
            textDirection: TextDirection.ltr,
            style: text.bodySmall?.copyWith(fontFamily: AppTheme.monoFamily, color: scheme.onSurfaceVariant),
          ),
          if (!payload.isSecure) ...[
            const SizedBox(height: 12),
            Text(l10n.linkInsecure, style: text.bodySmall?.copyWith(color: scheme.error)),
          ],
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
        FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.actionOpen)),
      ],
    ),
  );
  return answer ?? false;
}
