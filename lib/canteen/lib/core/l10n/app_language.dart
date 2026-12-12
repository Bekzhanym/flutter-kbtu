import 'dart:ui';

enum AppLanguage {
  kk('Қазақша'),
  en('English');

  const AppLanguage(this.title);

  final String title;

  Locale get locale => Locale(name);

  static AppLanguage fromCode(String? code) =>
      values.asNameMap()[code] ?? AppLanguage.kk;
}
