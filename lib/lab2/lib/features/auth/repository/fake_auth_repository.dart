import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/features/auth/repository/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.delay = const Duration(seconds: 1), this.failWith});

  static const int minPasswordLength = 8;

  final Duration delay;
  ApiException? failWith;
  int calls = 0;

  @override
  Future<String> login({
    required String email,
    required String password,
  }) async {
    calls++;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failWith case final e?) throw e;
    if (password.length < minPasswordLength) {
      throw const UnauthorizedException();
    }
    return 'tok_${email.trim().toLowerCase().hashCode.abs()}';
  }
}
