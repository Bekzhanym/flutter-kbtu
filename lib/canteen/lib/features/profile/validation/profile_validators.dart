import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

class ProfileValidators {
  ProfileValidators._();

  static const int nameMin = 2;
  static const int nameMax = 40;

  static final _studentId = RegExp(r'^\d{2}[A-Z]\d{6}$');

  static String? name(AppLocalizations l10n, String? text) {
    final v = (text ?? '').trim();
    if (v.isEmpty) return l10n.nameEmpty;
    if (v.length < nameMin) return l10n.nameMin(nameMin);
    if (v.length > nameMax) return l10n.nameMax(nameMax);
    return null;
  }

  static String? studentId(AppLocalizations l10n, String? text) {
    final v = (text ?? '').trim().toUpperCase();
    if (v.isEmpty) return l10n.studentIdEmpty;
    if (!_studentId.hasMatch(v)) return l10n.studentIdFormat;
    return null;
  }
}
