import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/auth/repository/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.delay = Duration.zero, this.failWith});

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
    final user = email.trim().toLowerCase().split('@').first;
    return 'tok_$user';
  }
}
