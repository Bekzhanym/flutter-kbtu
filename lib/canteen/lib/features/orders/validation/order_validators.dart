class OrderValidators {
  OrderValidators._();

  static const int opensAt = 9;
  static const int closesAt = 17;
  static const Duration minLead = Duration(minutes: 15);
  static const int maxQuantity = 5;
  static const int commentMax = 140;

  static String? pickup(DateTime? at, DateTime now, {DateTime? unchanged}) {
    if (at == null) return 'Choose a pickup time';
    if (at == unchanged) return null;
    final minutes = at.hour * 60 + at.minute;
    if (minutes < opensAt * 60 || minutes > closesAt * 60) {
      return 'The canteen is open 0$opensAt:00–$closesAt:00';
    }
    if (at.isBefore(now.add(minLead))) {
      return 'At least ${minLead.inMinutes} minutes from now';
    }
    return null;
  }

  static String? quantity(int q) {
    if (q < 1) return 'At least one';
    if (q > maxQuantity) return 'At most $maxQuantity per order';
    return null;
  }

  static String? comment(String? text) {
    final v = (text ?? '').trim();
    if (v.length > commentMax) return 'At most $commentMax characters';
    return null;
  }
}
