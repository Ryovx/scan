import 'package:flutter/widgets.dart';

import '../core/storage/history_store.dart';
import '../core/storage/preferences_store.dart';
import '../core/system/system_bridge.dart';

/// The app's long-lived objects, handed down once instead of passed through
/// every screen.
class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.preferences,
    required this.history,
    required this.system,
    required super.child,
  });

  final PreferencesStore preferences;
  final HistoryStore history;
  final SystemBridge system;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope above this widget.');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      preferences != oldWidget.preferences || history != oldWidget.history || system != oldWidget.system;
}
