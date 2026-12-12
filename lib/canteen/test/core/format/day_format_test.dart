import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/format/day_format.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  test('dayMonthYear', () {
    expect(DateTime(2026, 12, 1).dayMonthYear(l10n), '1 Dec 2026');
  });

  test('Kazakh puts the year first', () {
    final kk = lookupAppLocalizations(const Locale('kk'));
    expect(DateTime(2026, 12, 1).dayMonthYear(kk), '2026 ж. 1 желтоқсан');
  });

  test('a range in one year writes the year once', () {
    expect(
      dayRange(l10n, DateTime(2026, 12, 1), DateTime(2026, 12, 3)),
      '1 Dec – 3 Dec 2026',
    );
  });

  test('a range across New Year writes both years', () {
    expect(
      dayRange(l10n, DateTime(2026, 12, 28), DateTime(2027, 1, 3)),
      '28 Dec 2026 – 3 Jan 2027',
    );
  });
}
