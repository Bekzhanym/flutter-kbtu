import 'dart:developer';

import 'package:kbtu_canteen/core/api/api_client.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/core/json/json_read.dart';
import 'package:kbtu_canteen/features/menu/models/meal_category_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/models/meals_result.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/menu_cache.dart';

class HttpMealRepository implements MealRepository {
  HttpMealRepository(this._api, this._cache);

  final ApiClient _api;
  final MenuCache _cache;

  @override
  Future<List<MealCategory>> categories() async {
    try {
      final json = await _api.get('/categories.php');
      final items = _parse(
        'categories',
        () => asObject(
          json,
        ).list('categories', (e) => MealCategory.fromJson(asObject(e))),
      );
      await _cache.saveCategories(items);
      return items;
    } on NoConnectionException {
      return await _cache.loadCategories() ??
          (throw const NoConnectionException());
    }
  }

  @override
  Future<MealsResult> byCategory(String category) async {
    try {
      final json = await _api.get('/filter.php', query: {'c': category});
      final items = [
        for (final m in _meals('filter $category', json))
          m.inCategory(category),
      ];
      await _cache.saveCategory(category, items);
      return MealsResult(items);
    } on NoConnectionException {
      return await _cache.loadCategory(category) ??
          (throw const NoConnectionException());
    }
  }

  @override
  Future<MealsResult> search(String query) async {
    final json = await _api.get('/search.php', query: {'s': query.trim()});
    return MealsResult(_meals('search', json));
  }

  @override
  Future<Meal> byId(String id) async {
    final json = await _api.get('/lookup.php', query: {'i': id});
    final items = _meals('lookup $id', json);
    if (items.isEmpty) throw const NotFoundException();
    return items.first;
  }

  List<Meal> _meals(String resource, Object? json) => _parse(resource, () {
    final map = asObject(json);
    if (map['meals'] == null) return const <Meal>[];
    return map.list('meals', (e) => Meal.fromJson(asObject(e)));
  });

  T _parse<T>(String resource, T Function() parse) {
    try {
      return parse();
    } on JsonPathException catch (e) {
      log('$resource: $e', name: 'api');
      throw BadResponseException('$resource: $e');
    }
  }
}
