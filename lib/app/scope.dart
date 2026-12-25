import 'package:flutter/widgets.dart';

import '../core/data/history_store.dart';
import '../core/data/preferences_store.dart';
import '../core/platform/system_bridge.dart';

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
