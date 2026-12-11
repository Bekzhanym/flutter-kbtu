import 'package:kbtu_canteen/core/format/day_format.dart';

extension TimeFormat on DateTime {
  String get hm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  String dayLabel(DateTime now) {
    final days = DateTime.utc(
      year,
      month,
      day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    return switch (days) {
      0 => 'Today',
      1 => 'Tomorrow',
      -1 => 'Yesterday',
      _ => dayMonth,
    };
  }
}
