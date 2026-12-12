import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/features/orders/validation/order_validators.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  final now = DateTime(2026, 12, 15, 11, 0);

  test('pickup must be chosen, inside opening hours and 15 minutes ahead', () {
    expect(OrderValidators.pickup(l10n, null, now), 'Choose a pickup time');
    expect(
      OrderValidators.pickup(l10n, DateTime(2026, 12, 15, 18), now),
      contains('open'),
    );
    expect(
      OrderValidators.pickup(l10n, DateTime(2026, 12, 15, 11, 10), now),
      contains('15 minutes'),
    );
    expect(
      OrderValidators.pickup(l10n, DateTime(2026, 12, 15, 11, 15), now),
      isNull,
    );
  });

  test('an unchanged pickup of an existing order is accepted', () {
    final past = DateTime(2026, 12, 15, 10);
    expect(OrderValidators.pickup(l10n, past, now), isNotNull);
    expect(OrderValidators.pickup(l10n, past, now, unchanged: past), isNull);
  });

  test('comment length and quantity bounds', () {
    expect(OrderValidators.comment(l10n, 'x' * 140), isNull);
    expect(OrderValidators.comment(l10n, 'x' * 141), isNotNull);
    expect(OrderValidators.quantity(l10n, 0), isNotNull);
    expect(OrderValidators.quantity(l10n, 5), isNull);
    expect(OrderValidators.quantity(l10n, 6), isNotNull);
  });
}
