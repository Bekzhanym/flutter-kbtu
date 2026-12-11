import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/models/meal_category_model.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/models/meals_result.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';

class MenuProvider extends ChangeNotifier {
  MenuProvider(
    this._repo, {
    this.category,
    this.debounce = const Duration(milliseconds: 400),
  });

  final MealRepository _repo;
  final Duration debounce;

  List<MealCategory> categories = const [];
  String? category;
  String query = '';
  List<Meal> items = const [];
  ApiException? error;
  bool loading = false;
  bool fromCache = false;
  DateTime? savedAt;

  Timer? _debounceTimer;
  int _generation = 0;
  bool _disposed = false;

  bool get isSearching => query.isNotEmpty;

  Future<void> load() async {
    final gen = ++_generation;
    loading = true;
    error = null;
    _notify();
    try {
      if (categories.isEmpty) {
        categories = await _repo.categories();
        category = _pick(category);
      }
      final result = await _fetch();
      if (gen != _generation) return;
      items = result?.items ?? const [];
      fromCache = result?.fromCache ?? false;
      savedAt = result?.savedAt;
    } on ApiException catch (e) {
      if (gen != _generation) return;
      error = e;
    } finally {
      if (gen == _generation) {
        loading = false;
        _notify();
      }
    }
  }

  Future<void> selectCategory(String value) {
    _debounceTimer?.cancel();
    category = value;
    query = '';
    return load();
  }

  void onQueryChanged(String text) {
    _debounceTimer?.cancel();
    final next = text.trim();
    if (next == query) return;
    _debounceTimer = Timer(debounce, () {
      query = next;
      unawaited(load());
    });
  }

  Future<void> clearSearch() {
    _debounceTimer?.cancel();
    query = '';
    return load();
  }

  Future<MealsResult?> _fetch() async {
    final current = category;
    if (isSearching) return _repo.search(query);
    if (current == null) return null;
    return _repo.byCategory(current);
  }

  String? _pick(String? wanted) {
    if (categories.any((c) => c.name == wanted)) return wanted;
    return categories.isEmpty ? null : categories.first.name;
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _debounceTimer?.cancel();
    super.dispose();
  }
}
