import 'package:kbtu_canteen/features/menu/models/meal_model.dart';

class MealsResult {
  const MealsResult(this.items, {this.fromCache = false, this.savedAt});

  final List<Meal> items;
  final bool fromCache;
  final DateTime? savedAt;
}
