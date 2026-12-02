class AppConstants {
  AppConstants._();

  static const Duration requestTimeout = Duration(seconds: 10);

  static const String users = '/users';
  static String userById(int id) => '/users/$id';
}
