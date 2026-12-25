import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/theme.dart';
import '../../../l10n/app_localizations.dart';
import '../scanner_status.dart';

/// The camera surface, and the two ways it can refuse to work. The preview is
/// handed straight to the plugin so it is never rebuilt by scan state changes.
class CameraStage extends StatelessWidget {
  const CameraStage({
    super.key,
    required this.controller,
    required this.status,
    required this.onRetry,
    required this.onOpenSettings,
  });

  final MobileScannerController controller;
  final ValueListenable<ScannerStatus> status;
  final VoidCallback onRetry;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ScannerStatus>(
      valueListenable: status,
      builder: (context, value, _) {
        if (value == ScannerStatus.denied) {
          return _CameraProblem(
            title: AppLocalizations.of(context).cameraDeniedTitle,
            body: AppLocalizations.of(context).cameraDeniedBody,
            actionLabel: AppLocalizations.of(context).cameraDeniedAction,
            onAction: onOpenSettings,
            secondaryLabel: AppLocalizations.of(context).retry,
            onSecondary: onRetry,
          );
        }
        if (value == ScannerStatus.failed) {
          return _CameraProblem(
            title: AppLocalizations.of(context).cameraFailedTitle,
            body: AppLocalizations.of(context).cameraFailedBody,
            actionLabel: AppLocalizations.of(context).retry,
            onAction: onRetry,
          );
        }
        return MobileScanner(
          controller: controller,
          fit: BoxFit.cover,
          useAppLifecycleState: false,
          errorBuilder: (context, error) => _CameraProblem(
            title: AppLocalizations.of(context).cameraFailedTitle,
            body: AppLocalizations.of(context).cameraFailedBody,
            actionLabel: AppLocalizations.of(context).retry,
            onAction: onRetry,
          ),
        );
      },
    );
  }
}

class _CameraProblem extends StatelessWidget {
  const _CameraProblem({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.onAction,
    this.secondaryLabel,
    this.onSecondary,
  });

  final String title;
  final String body;
  final String actionLabel;
  final VoidCallback onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ColoredBox(
      color: BrandColours.ink,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.no_photography_outlined, size: 44, color: BrandColours.cyan),
              const SizedBox(height: 20),
              Text(title, textAlign: TextAlign.center, style: text.titleLarge?.copyWith(color: Colors.white)),
              const SizedBox(height: 10),
              Text(
                body,
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: 26),
              FilledButton(onPressed: onAction, child: Text(actionLabel)),
              if (secondaryLabel != null) ...[
                const SizedBox(height: 10),
                TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
