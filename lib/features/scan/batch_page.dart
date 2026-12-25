import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/format/format_label.dart';
import '../../core/platform/external_actions.dart';
import '../../l10n/app_localizations.dart';
import 'batch_session.dart';

class BatchPage extends StatelessWidget {
  const BatchPage({super.key, required this.session});

  final BatchSession session;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.batchTitle),
        actions: [
          ListenableBuilder(
            listenable: session,
            builder: (context, _) => session.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: l10n.batchClear,
                    icon: const Icon(Icons.delete_sweep_outlined),
                    onPressed: session.clear,
                  ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: session,
        builder: (context, _) {
          if (session.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(l10n.batchEmpty, textAlign: TextAlign.center, style: TextStyle(color: scheme.onSurfaceVariant)),
              ),
            );
          }
          final entries = session.entries;
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return ListTile(
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                      tileColor: scheme.surfaceContainerHigh,
                      title: Text(entry.raw, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text(formatLabel(l10n, entry.format)),
                      trailing: Text('${index + 1}', style: TextStyle(color: scheme.onSurfaceVariant)),
                    );
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => ExternalActions.copy(entries.map((entry) => entry.raw).join('\n')),
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          label: Text(l10n.batchCopyAll),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => SharePlus.instance.share(
                            ShareParams(text: entries.map((entry) => entry.raw).join('\n')),
                          ),
                          icon: const Icon(Icons.ios_share_rounded, size: 18),
                          label: Text(l10n.batchShareAll),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
