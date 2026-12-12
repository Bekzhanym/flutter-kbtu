import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

class AuthValidators {
  AuthValidators._();

  static const String domain = 'kbtu.kz';

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? email(AppLocalizations l10n, String? text) {
    final v = (text ?? '').trim().toLowerCase();
    if (v.isEmpty) return l10n.emailEmpty;
    if (!_email.hasMatch(v)) return l10n.emailInvalid;
    if (!v.endsWith('@$domain')) return l10n.emailDomain(domain);
    return null;
  }

  static String? password(AppLocalizations l10n, String? text) =>
      (text ?? '').isEmpty ? l10n.passwordEmpty : null;
}
