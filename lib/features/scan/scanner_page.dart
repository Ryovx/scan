import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../api/external_session.dart';
import '../../app/scope.dart';
import '../../app/theme/app_theme.dart';
import '../../core/barcode/parse/payload_parser.dart';
import '../../l10n/app_localizations.dart';
import '../generate/create_page.dart';
import '../history/history_page.dart';
import 'batch_page.dart';
import 'batch_session.dart';
import '../result/result_page.dart';
import '../settings/settings_page.dart';
import 'scanner_status.dart';
import 'widgets/camera_stage.dart';
import 'widgets/scan_overlay.dart';
import 'widgets/scanner_controls.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> with WidgetsBindingObserver {
  final BatchSession _batch = BatchSession();
  bool _batchMode = false;

  static const List<BarcodeFormat> _formats = [
    BarcodeFormat.qrCode,
    BarcodeFormat.microQrCode,
    BarcodeFormat.aztec,
    BarcodeFormat.dataMatrix,
    BarcodeFormat.pdf417,
    BarcodeFormat.ean13,
    BarcodeFormat.ean8,
    BarcodeFormat.upcA,
    BarcodeFormat.upcE,
    BarcodeFormat.code128,
    BarcodeFormat.code39,
    BarcodeFormat.code93,
    BarcodeFormat.itf14,
  ];

  static const Duration _lowLightDelay = Duration(seconds: 7);

  late final MobileScannerController _controller;
  final ValueNotifier<ScannerStatus> _status = ValueNotifier(ScannerStatus.starting);
  final ValueNotifier<bool> _torchOn = ValueNotifier(false);
  final ValueNotifier<bool> _lowLight = ValueNotifier(false);

  StreamSubscription<BarcodeCapture>? _captures;
  Timer? _lowLightTimer;
  bool _busy = false;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = MobileScannerController(
      formats: _formats,
      detectionSpeed: DetectionSpeed.noDuplicates,
      autoStart: false,
    )..addListener(_syncTorch);
    _captures = _controller.barcodes.listen(_onCapture, onError: (Object _) {});
    WidgetsBinding.instance.addPostFrameCallback((_) => _startCamera());
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    _lowLightTimer?.cancel();
    unawaited(_captures?.cancel());
    _controller.removeListener(_syncTorch);
    unawaited(_controller.dispose());
    _status.dispose();
    _torchOn.dispose();
    _lowLight.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_busy) return;
    switch (state) {
      case AppLifecycleState.resumed:
        unawaited(_startCamera());
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        unawaited(_stopCamera());
    }
  }

  Future<void> _startCamera() async {
    if (_disposed) return;
    try {
      await _controller.start();
      _status.value = ScannerStatus.scanning;
      _armLowLightHint();
    } on MobileScannerException catch (error) {
      _status.value = error.errorCode == MobileScannerErrorCode.permissionDenied
          ? ScannerStatus.denied
          : ScannerStatus.failed;
    }
  }

  Future<void> _stopCamera() async {
    _lowLightTimer?.cancel();
    _lowLight.value = false;
    try {
      await _controller.stop();
    } on MobileScannerException {
    }
  }

  void _syncTorch() {
    final on = _controller.value.torchState == TorchState.on;
    if (_torchOn.value != on) {
      _torchOn.value = on;
      if (on) _lowLight.value = false;
    }
  }

  void _armLowLightHint() {
    _lowLightTimer?.cancel();
    _lowLightTimer = Timer(_lowLightDelay, () {
      if (!mounted || _busy || !AppScope.of(context).preferences.autoTorch) return;
      if (_torchOn.value) return;
      _lowLight.value = true;
    });
  }

  Future<void> _onCapture(BarcodeCapture capture) async {
    if (_busy) return;
    String? value;
    BarcodeFormat format = BarcodeFormat.unknown;
    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue?.trim();
      if (raw != null && raw.isNotEmpty) {
        value = barcode.rawValue;
        format = barcode.format;
        break;
      }
    }
    if (value == null) return;

    _busy = true;
    _lowLightTimer?.cancel();
    _lowLight.value = false;
    await _stopCamera();
    if (AppScope.of(context).preferences.haptics) {
      unawaited(HapticFeedback.lightImpact());
    }
    await _openResult(value, format);
  }

  Future<void> _openResult(String value, BarcodeFormat format) async {
    if (_batchMode) {
      final added = _batch.add(value, format);
      final scope = AppScope.of(context);
      await scope.history.add(value, format);
      if (!mounted) return;
      if (!added) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).batchDuplicate), duration: const Duration(seconds: 2)));
      }
      _busy = false;
      return;
    }
    final scope = AppScope.of(context);
    final payload = PayloadParser.parse(value, format);
    await scope.history.add(value, format);
    if (!ExternalSession.scanning.value && mounted) {
      SemanticsService.announce(
        AppLocalizations.of(context).resultAnnounce(payload.headline),
        Directionality.of(context),
      );
    }
    if (ExternalSession.scanning.value) {
      await ExternalSession.complete(value, format.name);
      return;
    }
    if (!mounted) return;
    await Navigator.of(context).push(ResultPage.route(payload));
    if (!mounted) return;
    _busy = false;
    await _startCamera();
  }

  Future<void> _toggleTorch() async {
    try {
      await _controller.toggleTorch();
    } on MobileScannerException {
      return;
    }
    _syncTorch();
  }

  Future<void> _switchCamera() async {
    try {
      await _controller.switchCamera();
    } on MobileScannerException {
      return;
    }
  }

  Future<void> _scanFromImage() async {
    if (_busy) return;
    _busy = true;
    final scope = AppScope.of(context);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final path = await scope.system.pickImage();
    if (path == null) {
      _busy = false;
      return;
    }

    BarcodeCapture? capture;
    try {
      capture = await _controller.analyzeImage(path);
    } on MobileScannerException {
      capture = null;
    } finally {
      unawaited(File(path).delete().then((_) {}, onError: (Object _) {}));
    }

    String? value;
    BarcodeFormat format = BarcodeFormat.unknown;
    for (final barcode in capture?.barcodes ?? const <Barcode>[]) {
      final raw = barcode.rawValue?.trim();
      if (raw != null && raw.isNotEmpty) {
        value = barcode.rawValue;
        format = barcode.format;
        break;
      }
    }

    if (value == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.scanImageNoCode)));
      _busy = false;
      return;
    }
    await _openResult(value, format);
  }

  Future<void> _openHistory() async {
    _lowLightTimer?.cancel();
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const HistoryPage()));
    if (!mounted) return;
    _armLowLightHint();
  }

  Future<void> _openGenerate() async {
    _lowLightTimer?.cancel();
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const CreatePage()));
    if (!mounted) return;
    _armLowLightHint();
  }

  void _toggleBatch() {
    setState(() => _batchMode = !_batchMode);
    if (!_batchMode && !_batch.isEmpty) {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => BatchPage(session: _batch)));
    }
  }

  Future<void> _openSettings() async {
    _lowLightTimer?.cancel();
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SettingsPage()));
    if (!mounted) return;
    _armLowLightHint();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: BrandColours.ink,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: BrandColours.ink,
        body: Stack(
          fit: StackFit.expand,
          children: [
            CameraStage(
              controller: _controller,
              status: _status,
              onRetry: () {
                _status.value = ScannerStatus.starting;
                unawaited(_startCamera());
              },
              onOpenSettings: () => unawaited(scope.system.openAppSettings()),
            ),
            const IgnorePointer(child: ScanOverlay()),
            SafeArea(
              child: Column(
                children: [
                  ScannerTopBar(
                    onHistory: _openHistory,
                    onSettings: _openSettings,
                    onCreate: _openGenerate,
                    onBatch: _toggleBatch,
                    batchOn: _batchMode,
                    batchCount: _batch.count,
                    onPickImage: _scanFromImage,
                  ),
                  const Spacer(),
                  ValueListenableBuilder<bool>(
                    valueListenable: _lowLight,
                    builder: (context, visible, _) => AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: visible
                          ? _LowLightHint(
                              message: l10n.scanLowLight,
                              actionLabel: l10n.scanLowLightAction,
                              onPressed: _toggleTorch,
                            )
                          : const SizedBox(width: double.infinity, height: 56),
                    ),
                  ),
                  ScannerControls(
                    torchOn: _torchOn,
                    onToggleTorch: _toggleTorch,
                    onPickImage: _scanFromImage,
                    onSwitchCamera: _switchCamera,
                    onHistory: _openHistory,
                    onSettings: _openSettings,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LowLightHint extends StatelessWidget {
  const _LowLightHint({required this.message, required this.actionLabel, required this.onPressed});

  final String message;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 8, 8, 8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: onPressed,
              child: Text(actionLabel),
            ),
          ],
        ),
      ),
    );
  }
}
