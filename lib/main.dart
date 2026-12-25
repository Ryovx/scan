import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'api/api_channel.dart';
import 'api/external_session.dart';
import 'app/ryovx_scan_app.dart';
import 'core/data/history_store.dart';
import 'core/data/preferences_store.dart';
import 'core/platform/system_bridge.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await PreferencesStore.load();
  final history = await HistoryStore.load();
  await SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
  attachScanApi();
  ExternalSession.attach();
  runApp(RyovxScanApp(preferences: preferences, history: history, system: const SystemBridge()));
}
