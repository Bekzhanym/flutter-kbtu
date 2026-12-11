import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/repository/menu_cache.dart';

import '../models/meal_model_test.dart' show chickenHandi;

void main() {
  late Directory dir;
  late MenuCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('menu_cache_');
    cache = MenuCache(
      directory: () async => dir,
      now: () => DateTime.utc(2026, 12, 10, 9, 30),
    );
  });

  tearDown(() => dir.delete(recursive: true));

  test('nothing saved gives null', () async {
    expect(await cache.loadCategories(), isNull);
    expect(await cache.loadCategory('Chicken'), isNull);
  });

  test('a list is saved with its time and the other lists are kept', () async {
    final meal = Meal.fromJson(chickenHandi());
    await cache.saveCategory('Chicken', [meal]);
    await cache.saveCategory('Beef', const []);

    final chicken = await cache.loadCategory('Chicken');
    expect(chicken?.items.single.ingredients, meal.ingredients);
    expect(chicken?.savedAt, DateTime.utc(2026, 12, 10, 9, 30));
    expect(chicken?.fromCache, isTrue);
    expect((await cache.loadCategory('Beef'))?.items, isEmpty);
  });

  test('a corrupt file reads as nothing saved, not a crash', () async {
    await File('${dir.path}/${MenuCache.fileName}').writeAsString('{oops');

    expect(await cache.loadCategory('Chicken'), isNull);
    await cache.saveCategory('Chicken', const []);
    expect(await cache.loadCategory('Chicken'), isNotNull);
  });
}
