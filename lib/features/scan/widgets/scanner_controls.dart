import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

class ScannerControls extends StatelessWidget {
  const ScannerControls({
    super.key,
    required this.torchOn,
    required this.onToggleTorch,
    required this.onPickImage,
    required this.onSwitchCamera,
    required this.onHistory,
    required this.onSettings,
  });

  final ValueListenable<bool> torchOn;
  final VoidCallback onToggleTorch;
  final VoidCallback onPickImage;
  final VoidCallback onSwitchCamera;
  final VoidCallback onHistory;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          child: Text(
            l10n.scanHint,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _RoundButton(
                tooltip: l10n.scanSwitchCamera,
                icon: Icons.cameraswitch_outlined,
                onPressed: onSwitchCamera,
              ),
              _ShutterButton(tooltip: l10n.scanFromImage, onPressed: onPickImage),
              ValueListenableBuilder<bool>(
                valueListenable: torchOn,
                builder: (context, on, _) => _RoundButton(
                  tooltip: on ? l10n.scanTorchOff : l10n.scanTorchOn,
                  icon: on ? Icons.flashlight_on_rounded : Icons.flashlight_off_rounded,
                  active: on,
                  onPressed: onToggleTorch,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ScannerTopBar extends StatelessWidget {
  const ScannerTopBar({
    super.key,
    required this.onHistory,
    required this.onSettings,
    required this.onCreate,
    required this.onBatch,
    required this.batchOn,
    required this.batchCount,
    required this.onPickImage,
  });

  final VoidCallback onHistory;
  final VoidCallback onSettings;
  final VoidCallback onCreate;
  final VoidCallback onBatch;
  final bool batchOn;
  final int batchCount;
  final VoidCallback onPickImage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
      child: Row(
        children: [
          _RoundButton(tooltip: l10n.generateTitle, icon: Icons.qr_code_2_rounded, onPressed: onCreate),
          _RoundButton(
            tooltip: batchOn ? l10n.batchOff : l10n.batchOn,
            icon: Icons.layers_outlined,
            onPressed: onBatch,
            active: batchOn,
          ),
          if (batchCount > 0)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: Text(
                l10n.batchCount(batchCount),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
          const Spacer(),
          _RoundButton(tooltip: l10n.scanFromImage, icon: Icons.image_outlined, onPressed: onPickImage),
          _RoundButton(tooltip: l10n.historyTitle, icon: Icons.history_rounded, onPressed: onHistory),
          _RoundButton(tooltip: l10n.settingsTitle, icon: Icons.tune_rounded, onPressed: onSettings),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.tooltip, required this.icon, required this.onPressed, this.active = false});

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: active ? accent : Colors.black.withValues(alpha: 0.42),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: 52,
            height: 52,
            child: Icon(icon, size: 24, color: active ? BrandColours.ink : Colors.white, semanticLabel: tooltip),
          ),
        ),
      ),
    );
  }
}

class _ShutterButton extends StatelessWidget {
  const _ShutterButton({required this.tooltip, required this.onPressed});

  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: 72,
            height: 72,
            child: Icon(Icons.add_photo_alternate_outlined, size: 30, color: BrandColours.ink, semanticLabel: tooltip),
          ),
        ),
      ),
    );
  }
}
