import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'eula_text.dart';

class EulaPage extends StatefulWidget {
  const EulaPage({super.key, this.onReadToEnd});

  final VoidCallback? onReadToEnd;

  @override
  State<EulaPage> createState() => _EulaPageState();
}

class _EulaPageState extends State<EulaPage> {
  final ScrollController _scroll = ScrollController();
  bool _reported = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_checkEnd);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkEnd());
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _checkEnd() {
    if (_reported || widget.onReadToEnd == null || !_scroll.hasClients) return;
    final position = _scroll.position;
    if (position.pixels >= position.maxScrollExtent - 24) {
      _reported = true;
      widget.onReadToEnd!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final sections = eulaSections(Localizations.localeOf(context).languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.eulaTitle)),
      body: ListView(
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 36),
        children: [
          Text(l10n.eulaVersion(eulaVersion), style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 18),
          for (final section in sections) ...[
            Text(section.heading, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(section.body, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 20),
          ],
        ],
      ),
    );
  }
}
