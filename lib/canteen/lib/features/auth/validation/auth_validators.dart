class AuthValidators {
  AuthValidators._();

  static const String domain = 'kbtu.kz';

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? email(String? text) {
    final v = (text ?? '').trim().toLowerCase();
    if (v.isEmpty) return 'Enter your email';
    if (!_email.hasMatch(v)) return 'This does not look like an email';
    if (!v.endsWith('@$domain')) return 'Use your @$domain email';
    return null;
  }

  static String? password(String? text) =>
      (text ?? '').isEmpty ? 'Enter your password' : null;
}
