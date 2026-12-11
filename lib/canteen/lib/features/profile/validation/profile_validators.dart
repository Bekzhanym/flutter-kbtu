class ProfileValidators {
  ProfileValidators._();

  static const int nameMin = 2;
  static const int nameMax = 40;

  static final _studentId = RegExp(r'^\d{2}[A-Z]\d{6}$');

  static String? name(String? text) {
    final v = (text ?? '').trim();
    if (v.isEmpty) return 'Enter your name';
    if (v.length < nameMin) return 'At least $nameMin letters';
    if (v.length > nameMax) return 'At most $nameMax letters';
    return null;
  }

  static const String studentIdHint = 'Like 22B030123: year, letter, 6 digits';

  static String? studentId(String? text) {
    final v = (text ?? '').trim().toUpperCase();
    if (v.isEmpty) return 'Enter your student ID';
    if (!_studentId.hasMatch(v)) return studentIdHint;
    return null;
  }
}
