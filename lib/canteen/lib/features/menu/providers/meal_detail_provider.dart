import 'package:flutter/foundation.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';

class MealDetailProvider extends ChangeNotifier {
  MealDetailProvider(this._repo, this.id, {Meal? preview}) : meal = preview;

  final MealRepository _repo;
  final String id;

  Meal? meal;
  ApiException? error;
  bool loading = false;

  bool _disposed = false;

  Future<void> loadIfNeeded() async {
    if (meal?.isFull != true) await load();
  }

  Future<void> load() async {
    loading = true;
    error = null;
    _notify();
    try {
      meal = await _repo.byId(id);
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
