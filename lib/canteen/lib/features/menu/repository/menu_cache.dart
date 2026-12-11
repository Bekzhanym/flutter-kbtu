import 'dart:convert';
import 'dart:io';

import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/core/json/json_read.dart';
import 'package:kbtu_canteen/features/menu/models/meal_category_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/models/meals_result.dart';
import 'package:path_provider/path_provider.dart';

class MenuCache {
  MenuCache({Future<Directory> Function()? directory, DateTime Function()? now})
    : _directory = directory ?? getApplicationDocumentsDirectory,
      _now = now ?? DateTime.now;

  static const fileName = 'menu.json';

  final Future<Directory> Function() _directory;
  final DateTime Function() _now;

  Future<File> _file() async => File('${(await _directory()).path}/$fileName');

  Future<void> saveCategories(List<MealCategory> categories) => _update((all) {
    all['categories'] = [for (final c in categories) c.toJson()];
  });

  Future<void> saveCategory(String category, List<Meal> meals) =>
      _update((all) {
        final lists = switch (all['lists']) {
          final Map<String, dynamic> m => m,
          _ => <String, dynamic>{},
        };
        lists[category] = {
          'savedAt': _now().toIso8601String(),
          'meals': [for (final m in meals) m.toJson()],
        };
        all['lists'] = lists;
      });

  Future<List<MealCategory>?> loadCategories() async {
    final all = await _read();
    if (all == null || all['categories'] == null) return null;
    return _safe(
      () => all.list('categories', (e) => MealCategory.fromJson(asObject(e))),
    );
  }

  Future<MealsResult?> loadCategory(String category) async {
    final all = await _read();
    if (all == null) return null;
    return _safe(() {
      final list = all.opt<Map<String, dynamic>>('lists')?[category];
      if (list == null) return null;
      final json = asObject(list);
      return MealsResult(
        json.list('meals', (e) => Meal.fromJson(asObject(e))),
        fromCache: true,
        savedAt: json.date('savedAt'),
      );
    });
  }

  Future<void> _update(void Function(Map<String, dynamic> all) change) async {
    final all = await _read() ?? <String, dynamic>{};
    change(all);
    await (await _file()).writeAsString(jsonEncode(all));
  }

  Future<Map<String, dynamic>?> _read() async {
    final file = await _file();
    if (!await file.exists()) return null;
    try {
      final json = jsonDecode(await file.readAsString());
      return json is Map<String, dynamic> ? json : null;
    } on FormatException {
      return null;
    }
  }

  T? _safe<T>(T? Function() read) {
    try {
      return read();
    } on JsonPathException {
      return null;
    }
  }
}
