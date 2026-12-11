import 'package:kbtu_canteen/core/json/json_read.dart';
import 'package:kbtu_canteen/features/menu/models/ingredient_model.dart';

class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.thumb,
    this.category,
    this.area,
    this.instructions,
    this.ingredients = const [],
  });

  static const int basePrice = 900;
  static const int priceStep = 100;
  static const int priceLevels = 9;

  final String id;
  final String name;
  final String thumb;
  final String? category;
  final String? area;
  final String? instructions;
  final List<Ingredient> ingredients;

  bool get isFull => instructions != null;

  int get price {
    final sum = id.codeUnits.fold<int>(0, (a, b) => a + b);
    return basePrice + sum % priceLevels * priceStep;
  }

  factory Meal.fromJson(Map<String, dynamic> json) {
    final instructions = json.opt<String>('strInstructions')?.trim();
    return Meal(
      id: json.req<String>('idMeal'),
      name: json.req<String>('strMeal'),
      thumb: json.req<String>('strMealThumb'),
      category: json.opt<String>('strCategory'),
      area: json.opt<String>('strArea'),
      instructions: instructions == null || instructions.isEmpty
          ? null
          : instructions,
      ingredients: Ingredient.listFrom(json),
    );
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': thumb,
    'strCategory': category,
    'strArea': area,
    'strInstructions': instructions,
    for (var i = 0; i < ingredients.length; i++) ...{
      'strIngredient${i + 1}': ingredients[i].name,
      'strMeasure${i + 1}': ingredients[i].measure,
    },
  };

  Meal inCategory(String value) => Meal(
    id: id,
    name: name,
    thumb: thumb,
    category: value,
    area: area,
    instructions: instructions,
    ingredients: ingredients,
  );
}
