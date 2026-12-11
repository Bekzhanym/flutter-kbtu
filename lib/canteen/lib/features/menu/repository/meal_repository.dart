import 'package:kbtu_canteen/features/menu/models/meal_category_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/models/meals_result.dart';

abstract interface class MealRepository {
  Future<List<MealCategory>> categories();

  Future<MealsResult> byCategory(String category);

  Future<MealsResult> search(String query);

  Future<Meal> byId(String id);
}
