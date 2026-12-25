import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../core/app_info.dart';
import '../../l10n/app_localizations.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        children: [
          Text(l10n.privacyIntro, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 22),
          _Statement(icon: Icons.no_encryption_gmailerrorred_rounded, text: l10n.privacyNetwork),
          _Statement(icon: Icons.videocam_off_outlined, text: l10n.privacyCamera),
          _Statement(icon: Icons.lock_outline_rounded, text: l10n.privacyPermission),
          _Statement(icon: Icons.block_rounded, text: l10n.privacyData),
          _Statement(icon: Icons.phone_android_rounded, text: l10n.privacyHistory),
          const SizedBox(height: 26),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.verified_user_outlined, size: 16, color: scheme.onSurfaceVariant),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  AppInfo.tagline,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontFamily: AppTheme.monoFamily,
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Statement extends StatelessWidget {
  const _Statement({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: scheme.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
