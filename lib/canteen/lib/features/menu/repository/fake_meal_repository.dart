import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/models/ingredient_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_category_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/models/meals_result.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';

class FakeMealRepository implements MealRepository {
  FakeMealRepository({
    this.delay = Duration.zero,
    this.failWith,
    List<Meal>? meals,
  }) : _meals = meals ?? fakeMeals;

  final Duration delay;
  ApiException? failWith;
  final List<Meal> _meals;
  final List<String> calls = [];

  @override
  Future<List<MealCategory>> categories() async {
    await _tick('categories');
    return fakeCategories;
  }

  @override
  Future<MealsResult> byCategory(String category) async {
    await _tick('category:$category');
    return MealsResult([
      for (final m in _meals)
        if (m.category == category) m,
    ]);
  }

  @override
  Future<MealsResult> search(String query) async {
    await _tick('search:$query');
    final q = query.trim().toLowerCase();
    return MealsResult([
      for (final m in _meals)
        if (m.name.toLowerCase().contains(q)) m,
    ]);
  }

  @override
  Future<Meal> byId(String id) async {
    await _tick('id:$id');
    for (final m in _meals) {
      if (m.id == id) return m;
    }
    throw const NotFoundException();
  }

  Future<void> _tick(String call) async {
    calls.add(call);
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failWith case final e?) throw e;
  }
}

const _images = 'https://www.themealdb.com/images';

const fakeCategories = [
  MealCategory(name: 'Chicken', thumb: '$_images/category/chicken.png'),
  MealCategory(name: 'Beef', thumb: '$_images/category/beef.png'),
  MealCategory(name: 'Vegetarian', thumb: '$_images/category/vegetarian.png'),
  MealCategory(name: 'Dessert', thumb: '$_images/category/dessert.png'),
];

Meal _meal(
  String id,
  String name,
  String category,
  String area,
  String image,
  List<(String, String)> ingredients,
) => Meal(
  id: id,
  name: name,
  thumb: '$_images/media/meals/$image.jpg',
  category: category,
  area: area,
  instructions: 'Prepared fresh in the KBTU canteen kitchen every morning.',
  ingredients: [
    for (final (name, measure) in ingredients)
      Ingredient(name: name, measure: measure),
  ],
);

final fakeMeals = [
  _meal('52795', 'Chicken Handi', 'Chicken', 'India', 'wyxwsp1486979827', [
    ('Chicken', '1.2 kg'),
    ('Onion', '5 sliced'),
    ('Yogurt', '1 cup'),
  ]),
  _meal('53050', 'Ayam Percik', 'Chicken', 'Malaysian', '020z181619788503', [
    ('Chicken thighs', '6'),
    ('Coconut milk', '400 ml'),
  ]),
  _meal(
    '53466',
    'Belgian Waterzooi Chicken',
    'Chicken',
    'Belgian',
    'nmxec11782498644',
    [
      ('Chicken', '1 whole'),
      ('Leek', '2'),
      ('Cream', '200 ml'),
    ],
  ),
  _meal(
    '53281',
    'Algerian Kefta (Meatballs)',
    'Beef',
    'Algerian',
    '8rfd4q1764112993',
    [
      ('Minced beef', '500 g'),
      ('Cumin', '1 tsp'),
    ],
  ),
  _meal('53334', 'Arepa Pabellón', 'Beef', 'Venezuela', '13fg4j1764441982', [
    ('Corn flour', '2 cups'),
    ('Shredded beef', '300 g'),
    ('Black beans', '1 can'),
  ]),
  _meal(
    '53158',
    'Air fryer patatas bravas',
    'Vegetarian',
    'Spanish',
    '3m8yae1763257951',
    [
      ('Potatoes', '600 g'),
      ('Paprika', '1 tsp'),
    ],
  ),
  _meal(
    '53278',
    'Aubergine & hummus grills',
    'Vegetarian',
    'Turkish',
    'zub3s91764110535',
    [
      ('Aubergine', '2'),
      ('Hummus', '200 g'),
    ],
  ),
  _meal('53138', 'Alfajores', 'Dessert', 'Argentina', 'a4kgf21763075288', [
    ('Cornflour', '300 g'),
    ('Dulce de leche', '1 jar'),
  ]),
  _meal(
    '53111',
    'Anzac biscuits',
    'Dessert',
    'Australian',
    'q47rkb1762324620',
    [
      ('Oats', '85 g'),
      ('Golden syrup', '1 tbsp'),
    ],
  ),
];
