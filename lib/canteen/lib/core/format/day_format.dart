import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

extension DayFormat on DateTime {
  String dayMonthYear(AppLocalizations l10n) =>
      l10n.dayMonthYear(day, l10n.month('m$month'), year);

  String dayMonth(AppLocalizations l10n) =>
      l10n.dayMonth(day, l10n.month('m$month'));
}

String dayRange(AppLocalizations l10n, DateTime start, DateTime end) =>
    start.year == end.year
    ? '${start.dayMonth(l10n)} – ${end.dayMonthYear(l10n)}'
    : '${start.dayMonthYear(l10n)} – ${end.dayMonthYear(l10n)}';
