import 'package:flutter/foundation.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/core/storage/secure_store.dart';
import 'package:trip_planner/features/auth/repository/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._repo, this._store, {this._token});

  final AuthRepository _repo;
  final SecureStore _store;

  String? _token;
  bool loading = false;
  ApiException? error;

  bool get signedIn => _token != null;

  Future<bool> login(String email, String password) async {
    if (loading) return false;
    loading = true;
    error = null;
    notifyListeners();
    try {
      final token = await _repo.login(email: email, password: password);
      await _store.saveToken(token);
      _token = token;
      return true;
    } on ApiException catch (e) {
      error = e;
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _store.clear();
    _token = null;
    notifyListeners();
  }
}
