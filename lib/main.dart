import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/ryovx_scan_app.dart';
import 'core/storage/history_store.dart';
import 'core/storage/preferences_store.dart';
import 'core/system/system_bridge.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await PreferencesStore.load();
  final history = await HistoryStore.load();
  await SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
  runApp(RyovxScanApp(preferences: preferences, history: history, system: const SystemBridge()));
}
