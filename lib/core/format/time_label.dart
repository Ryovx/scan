import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

String scanTimeLabel(BuildContext context, DateTime when) {
  final l10n = AppLocalizations.of(context);
  final localizations = MaterialLocalizations.of(context);
  final now = DateTime.now();
  final today = DateUtils.dateOnly(now);
  final day = DateUtils.dateOnly(when);
  final time = localizations.formatTimeOfDay(
    TimeOfDay.fromDateTime(when),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );

  if (day == today) {
    return now.difference(when).inMinutes < 1 ? l10n.timeJustNow : l10n.timeToday(time);
  }
  if (day == today.subtract(const Duration(days: 1))) return l10n.timeYesterday(time);
  return localizations.formatMediumDate(when);
}
