import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/features/menu/models/ingredient_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';

Map<String, dynamic> chickenHandi() => {
  'idMeal': '52795',
  'strMeal': 'Chicken Handi',
  'strMealThumb': 'https://www.themealdb.com/images/media/meals/x.jpg',
  'strCategory': 'Chicken',
  'strArea': 'India',
  'strInstructions': '  Cook it.  ',
  'strIngredient1': 'Chicken',
  'strMeasure1': '1.2 kg',
  'strIngredient2': ' Onion ',
  'strMeasure2': null,
  'strIngredient3': '',
  'strMeasure3': '',
  'strIngredient4': null,
};

Map<String, dynamic> filterItem() => {
  'idMeal': '53050',
  'strMeal': 'Ayam Percik',
  'strMealThumb': 'https://www.themealdb.com/images/media/meals/y.jpg',
};

void main() {
  test('fromJson reads a full meal and flattens the numbered ingredients', () {
    final meal = Meal.fromJson(chickenHandi());

    expect(meal.id, '52795');
    expect(meal.category, 'Chicken');
    expect(meal.instructions, 'Cook it.');
    expect(meal.isFull, isTrue);
    expect(meal.ingredients, const [
      Ingredient(name: 'Chicken', measure: '1.2 kg'),
      Ingredient(name: 'Onion', measure: ''),
    ]);
  });

  test('a filter.php item has only id, name and thumb', () {
    final meal = Meal.fromJson(filterItem());

    expect(meal.category, isNull);
    expect(meal.area, isNull);
    expect(meal.isFull, isFalse);
    expect(meal.ingredients, isEmpty);
    expect(meal.inCategory('Chicken').category, 'Chicken');
  });

  test('toJson and fromJson give back the same meal', () {
    final meal = Meal.fromJson(chickenHandi());
    final again = Meal.fromJson(meal.toJson());

    expect(again.name, meal.name);
    expect(again.area, meal.area);
    expect(again.instructions, meal.instructions);
    expect(again.ingredients, meal.ingredients);
  });

  test('a wrong type names the field', () {
    final json = chickenHandi()..['idMeal'] = 52795;

    expect(
      () => Meal.fromJson(json),
      throwsA(
        isA<JsonPathException>().having((e) => e.path, 'path', 'idMeal'),
      ),
    );
  });

  test('the price depends only on the id and stays in the canteen range', () {
    final a = Meal.fromJson(chickenHandi());
    final b = Meal.fromJson(chickenHandi()..['strMeal'] = 'Other name');

    expect(a.price, 1600);
    expect(b.price, a.price);
    for (final id in ['1', '52772', '53050', '99999']) {
      final p = Meal(id: id, name: '', thumb: '').price;
      expect(p, inInclusiveRange(900, 1700));
    }
  });
}
