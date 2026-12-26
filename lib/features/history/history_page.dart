import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/scope.dart';
import '../../core/barcode/model/scan_payload.dart';
import '../../core/barcode/model/scan_record.dart';
import '../../core/barcode/parse/payload_parser.dart';
import '../../core/format/format_label.dart';
import '../../core/format/time_label.dart';
import '../../l10n/app_localizations.dart';
import '../result/result_page.dart';
import 'history_export.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final Set<String> _selected = {};
  final TextEditingController _search = TextEditingController();

  String _query = '';
  PayloadKind? _kind;
  bool _searching = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<ScanRecord> _visible(List<ScanRecord> all) =>
      all.where((record) => record.matches(_query, _kind)).toList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);

    return ListenableBuilder(
      listenable: scope.history,
      builder: (context, _) {
        final all = scope.history.records;
        final visible = _visible(all);
        return Scaffold(
          appBar: _selected.isEmpty
              ? AppBar(
                  title: Text(l10n.historyTitle),
                  actions: [
                    IconButton(
                      tooltip: l10n.historySearch,
                      icon: Icon(_searching ? Icons.search_off_rounded : Icons.search_rounded),
                      onPressed: _toggleSearch,
                    ),
                    if (all.isNotEmpty)
                      PopupMenuButton<String>(
                        tooltip: l10n.historyExport,
                        icon: const Icon(Icons.ios_share_rounded),
                        onSelected: (value) => _export(value),
                        itemBuilder: (context) => [
                          PopupMenuItem(value: 'csv', child: Text(l10n.historyExportCsv)),
                          PopupMenuItem(value: 'json', child: Text(l10n.historyExportJson)),
                        ],
                      ),
                    if (all.isNotEmpty)
                      IconButton(
                        tooltip: l10n.historyClear,
                        icon: const Icon(Icons.delete_sweep_outlined),
                        onPressed: () => _confirmClear(context),
                      ),
                    const SizedBox(width: 4),
                  ],
                )
              : AppBar(
                  leading: IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => setState(_selected.clear),
                  ),
                  title: Text(l10n.historySelected(_selected.length)),
                  actions: [
                    IconButton(
                      tooltip: l10n.historyDeleteSelected,
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () => _deleteSelected(context),
                    ),
                    const SizedBox(width: 4),
                  ],
                ),
          body: all.isEmpty
              ? const _EmptyHistory()
              : Column(
                  children: [
                    if (_searching)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                        child: TextField(
                          controller: _search,
                          autofocus: true,
                          onChanged: (value) => setState(() => _query = value),
                          decoration: InputDecoration(
                            hintText: l10n.historySearchHint,
                            prefixIcon: const Icon(Icons.search_rounded),
                            border: const OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                    SizedBox(
                      height: 48,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                        children: [
                          _filterChip(l10n.historyFilterAll, null),
                          for (final kind in PayloadKind.values) _filterChip(_kindLabel(l10n, kind), kind),
                        ],
                      ),
                    ),
                    Expanded(
                      child: visible.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(32),
                                child: Text(
                                  l10n.historyNoMatch,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                              itemCount: visible.length,
                              separatorBuilder: (_, _) => const SizedBox(height: 6),
                              itemBuilder: (context, index) {
                                final record = visible[index];
                                return _HistoryTile(
                                  record: record,
                                  index: index,
                                  selected: _selected.contains(record.id),
                                  selecting: _selected.isNotEmpty,
                                  onTap: () => _tap(record),
                                  onLongPress: () => setState(() => _selected.add(record.id)),
                                );
                              },
                            ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _filterChip(String label, PayloadKind? kind) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _kind == kind,
        onSelected: (_) => setState(() => _kind = kind),
      ),
    );
  }

  void _tap(ScanRecord record) {
    if (_selected.isNotEmpty) {
      setState(() {
        if (!_selected.remove(record.id)) _selected.add(record.id);
      });
      return;
    }
    Navigator.of(context).push(ResultPage.route(PayloadParser.parse(record.raw, record.format)));
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      if (!_searching) {
        _search.clear();
        _query = '';
      }
    });
  }

  String _kindLabel(AppLocalizations l10n, PayloadKind kind) => switch (kind) {
        PayloadKind.link => l10n.typeLink,
        PayloadKind.wifi => l10n.typeWifi,
        PayloadKind.contact => l10n.typeContact,
        PayloadKind.email => l10n.typeEmail,
        PayloadKind.phone => l10n.typePhone,
        PayloadKind.sms => l10n.typeSms,
        PayloadKind.location => l10n.typeLocation,
        PayloadKind.product => l10n.typeProduct,
        PayloadKind.text => l10n.typeText,
      };

  Future<void> _deleteSelected(BuildContext context) async {
    final scope = AppScope.of(context);
    final ids = _selected.toList();
    setState(_selected.clear);
    await scope.history.removeMany(ids);
  }

  Future<void> _export(String extension) async {
    final scope = AppScope.of(context);
    final records = _visible(scope.history.records);
    if (records.isEmpty) return;
    final content = extension == 'csv' ? HistoryExport.csv(records) : HistoryExport.json(records);
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/${HistoryExport.fileName(extension)}');
    await file.writeAsString(content);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: extension == 'csv' ? 'text/csv' : 'application/json')],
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
  const _HistoryTile({
    required this.record,
    required this.index,
    required this.selected,
    required this.selecting,
    required this.onTap,
    required this.onLongPress,
  });

  final ScanRecord record;
  final int index;
  final bool selected;
  final bool selecting;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final payload = PayloadParser.parse(record.raw, record.format);

    return Dismissible(
      key: ValueKey(record.id),
      direction: selecting ? DismissDirection.none : DismissDirection.endToStart,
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
        tileColor: selected ? scheme.primaryContainer : scheme.surfaceContainerHighest,
        leading: selecting
            ? Icon(selected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: scheme.primary)
            : Icon(payloadKindIcon(payload.kind), color: scheme.primary),
        title: Text(payload.headline, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${formatLabel(l10n, record.format)} · ${scanTimeLabel(context, record.scannedAt)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        trailing: selecting ? null : const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
        onLongPress: onLongPress,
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
