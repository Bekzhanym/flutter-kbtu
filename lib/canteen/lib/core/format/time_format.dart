import 'package:kbtu_canteen/core/format/day_format.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

extension TimeFormat on DateTime {
  String get hm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  int daysFrom(DateTime now) => DateTime.utc(
    year,
    month,
    day,
  ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;

  String dayLabel(AppLocalizations l10n, DateTime now) =>
      switch (daysFrom(now)) {
        0 => l10n.today,
        1 => l10n.tomorrow,
        -1 => l10n.yesterday,
        _ => dayMonth(l10n),
      };
}
