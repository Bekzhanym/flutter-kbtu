import 'package:kbtu_canteen/core/format/compact_number.dart';

extension MoneyFormat on int {
  String get tenge => '${grouped.replaceAll(',', ' ')} ₸';
}
