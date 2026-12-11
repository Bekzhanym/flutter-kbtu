import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/core/storage/secure_store.dart';
import 'package:trip_planner/features/auth/providers/auth_provider.dart';
import 'package:trip_planner/features/auth/repository/fake_auth_repository.dart';

void main() {
  late SecureStore store;
  late FakeAuthRepository repo;
  late AuthProvider auth;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    store = SecureStore();
    repo = FakeAuthRepository(delay: Duration.zero);
    auth = AuthProvider(repo, store);
  });

  test('a good login stores the token in secure storage', () async {
    expect(await auth.login('a@b.kz', '12345678'), isTrue);
    expect(auth.signedIn, isTrue);
    expect(await store.readToken(), startsWith('tok_'));
  });

  test('a wrong password → UnauthorizedException, nothing stored', () async {
    expect(await auth.login('a@b.kz', 'short'), isFalse);
    expect(auth.error, isA<UnauthorizedException>());
    expect(auth.signedIn, isFalse);
    expect(await store.readToken(), isNull);
  });

  test('no network → NoConnection, shown as an error', () async {
    repo.failWith = const NoConnectionException();
    await auth.login('a@b.kz', '12345678');
    expect(auth.error, isA<NoConnectionException>());
  });

  test('a double tap sends one request', () async {
    final slow = FakeAuthRepository(delay: const Duration(milliseconds: 20));
    final p = AuthProvider(slow, store);
    final first = p.login('a@b.kz', '12345678');
    await p.login('a@b.kz', '12345678');
    await first;
    expect(slow.calls, 1);
  });

  test('logout deletes the token', () async {
    await auth.login('a@b.kz', '12345678');
    await auth.logout();
    expect(auth.signedIn, isFalse);
    expect(await store.readToken(), isNull);
  });

  test('a token found at startup means signed in', () {
    expect(AuthProvider(repo, store, token: 'tok_1').signedIn, isTrue);
  });
}
