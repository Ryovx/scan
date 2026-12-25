import 'package:flutter/material.dart';

import '../../app/scope.dart';
import '../../core/barcode/model/scan_record.dart';
import '../../core/barcode/parse/payload_parser.dart';
import '../../core/format/format_label.dart';
import '../../core/format/time_label.dart';
import '../../l10n/app_localizations.dart';
import '../result/result_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
        actions: [
          ListenableBuilder(
            listenable: scope.history,
            builder: (context, _) => scope.history.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: l10n.historyClear,
                    icon: const Icon(Icons.delete_sweep_outlined),
                    onPressed: () => _confirmClear(context),
                  ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListenableBuilder(
        listenable: scope.history,
        builder: (context, _) {
          final records = scope.history.records;
          if (records.isEmpty) return const _EmptyHistory();
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
            itemCount: records.length,
            separatorBuilder: (_, _) => const SizedBox(height: 6),
            itemBuilder: (context, index) => _HistoryTile(
              record: records[index],
              index: index,
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.historyClearTitle),
        content: Text(l10n.historyClearBody),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.actionDelete)),
        ],
      ),
    );
    if (confirmed ?? false) await scope.history.clear();
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.record, required this.index});

  final ScanRecord record;
  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final payload = PayloadParser.parse(record.raw, record.format);

    return Dismissible(
      key: ValueKey(record.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: scheme.error.withValues(alpha: 0.14),
          borderRadius: const BorderRadius.all(Radius.circular(18)),
        ),
        child: Icon(Icons.delete_outline_rounded, color: scheme.error),
      ),
      onDismissed: (_) async {
        await scope.history.remove(record.id);
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(l10n.historyDeleted),
              action: SnackBarAction(
                label: l10n.actionCancel,
                onPressed: () => scope.history.restore(record, index),
              ),
            ),
          );
      },
      child: ListTile(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(18))),
        tileColor: scheme.surfaceContainerHighest,
        leading: Icon(payloadKindIcon(payload.kind), color: scheme.primary),
        title: Text(payload.headline, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${formatLabel(l10n, record.format)} · ${scanTimeLabel(context, record.scannedAt)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.of(context).push(ResultPage.route(payload)),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code_scanner_rounded, size: 44, color: scheme.onSurfaceVariant),
            const SizedBox(height: 18),
            Text(l10n.historyEmptyTitle, textAlign: TextAlign.center, style: text.titleMedium),
            const SizedBox(height: 8),
            Text(
              l10n.historyEmptyBody,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
