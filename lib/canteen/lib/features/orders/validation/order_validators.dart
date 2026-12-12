import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

class OrderValidators {
  OrderValidators._();

  static const int opensAt = 9;
  static const int closesAt = 17;
  static const Duration minLead = Duration(minutes: 15);
  static const int maxQuantity = 5;
  static const int commentMax = 140;

  static String? pickup(
    AppLocalizations l10n,
    DateTime? at,
    DateTime now, {
    DateTime? unchanged,
  }) {
    if (at == null) return l10n.pickupEmpty;
    if (at == unchanged) return null;
    final minutes = at.hour * 60 + at.minute;
    if (minutes < opensAt * 60 || minutes > closesAt * 60) {
      return l10n.pickupClosed('0$opensAt:00', '$closesAt:00');
    }
    if (at.isBefore(now.add(minLead))) {
      return l10n.pickupTooSoon(minLead.inMinutes);
    }
    return null;
  }

  static String? quantity(AppLocalizations l10n, int q) {
    if (q < 1) return l10n.quantityMin;
    if (q > maxQuantity) return l10n.quantityMax(maxQuantity);
    return null;
  }

  static String? comment(AppLocalizations l10n, String? text) {
    final v = (text ?? '').trim();
    if (v.length > commentMax) return l10n.commentMax(commentMax);
    return null;
  }
}
