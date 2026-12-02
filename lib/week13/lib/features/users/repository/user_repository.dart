import 'package:week13/features/users/models/user_model.dart';
import 'package:week13/features/users/models/users_result.dart';

abstract interface class UserRepository {
  Future<UsersResult> getAll();
  Future<User> getById(int id);
  Future<User> create(User draft);
}
