import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme.dart';
import '../../../l10n/app_localizations.dart';

/// The card that holds a result's fields.
class DetailPanel extends StatelessWidget {
  const DetailPanel({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: const BorderRadius.all(Radius.circular(22)),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < children.length; index++) ...[
            if (index > 0) Divider(color: scheme.outlineVariant, height: 1),
            children[index],
          ],
        ],
      ),
    );
  }
}

/// One labelled value inside a panel, with its own copy button.
class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.label,
    required this.value,
    this.mono = false,
    this.copyable = true,
    this.trailing,
  });

  final String label;
  final String value;

  /// Technical values (addresses, keys, numbers) are laid out left to right
  /// even in an Arabic interface, because that is the order they are written in.
  final bool mono;
  final bool copyable;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final body = Text(
      value,
      textAlign: TextAlign.start,
      textDirection: mono ? TextDirection.ltr : null,
      style: mono
          ? text.bodyLarge?.copyWith(fontFamily: AppTheme.monoFamily, fontSize: 15, letterSpacing: 0.2)
          : text.bodyLarge,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: body),
              if (trailing != null) trailing!,
              if (copyable)
                _CopyButton(value: value, label: label),
            ],
          ),
        ],
      ),
    );
  }
}

class _CopyButton extends StatelessWidget {
  const _CopyButton({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      tooltip: '${l10n.actionCopy} · $label',
      visualDensity: VisualDensity.compact,
      icon: const Icon(Icons.copy_rounded, size: 20),
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: value));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.actionCopied), duration: const Duration(seconds: 2)));
      },
    );
  }
}

/// Free text, shown as it was written.
class DetailText extends StatelessWidget {
  const DetailText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: SelectableText(
        text,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
