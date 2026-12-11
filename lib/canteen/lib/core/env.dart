class Env {
  Env._();

  static const String name = String.fromEnvironment('ENV', defaultValue: 'dev');

  static const bool useFakes = bool.fromEnvironment('USE_FAKES');

  static const String mealsHost = String.fromEnvironment(
    'MEALS_HOST',
    defaultValue: 'www.themealdb.com',
  );
  static const String mealsBasePath = String.fromEnvironment(
    'MEALS_BASE_PATH',
    defaultValue: '/api/json/v1/1',
  );

  static const String ordersHost = String.fromEnvironment('ORDERS_HOST');
  static const String ordersBasePath = String.fromEnvironment(
    'ORDERS_BASE_PATH',
  );
}
