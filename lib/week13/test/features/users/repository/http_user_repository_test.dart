import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:week13/core/errors/api_exception.dart';
import 'package:week13/core/network/api_client.dart';
import 'package:week13/core/storage/secure_store.dart';
import 'package:week13/features/users/models/user_model.dart';
import 'package:week13/features/users/repository/http_user_repository.dart';
import 'package:week13/features/users/repository/users_cache.dart';

import '../../../fakes/user1_json.dart';

HttpUserRepository repoWith(MockClientHandler handler) => HttpUserRepository(
  ApiClient(MockClient(handler), SecureStore()),
  UsersCache(directory: () => throw StateError('no disk in unit tests')),
);

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  group('status → exception', () {
    test('404 → NotFoundException', () {
      final repo = repoWith(
        (_) async => http.Response('{"error":"gone"}', 404),
      );

      expect(repo.getById(99), throwsA(isA<NotFoundException>()));
    });

    test('500 → ServerException', () {
      final repo = repoWith((_) async => http.Response('', 500));

      expect(
        repo.getById(1),
        throwsA(isA<ServerException>().having((e) => e.status, 'status', 500)),
      );
    });

    test('SocketException → NoConnectionException', () {
      final repo = repoWith((_) async => throw const SocketException('down'));

      expect(repo.getById(1), throwsA(isA<NoConnectionException>()));
    });

    test('401 → UnauthorizedException', () {
      final repo = repoWith((_) async => http.Response('{}', 401));

      expect(repo.getById(1), throwsA(isA<UnauthorizedException>()));
    });

    test('not JSON → BadResponseException', () {
      final repo = repoWith((_) async => http.Response('<html>', 200));

      expect(repo.getById(1), throwsA(isA<BadResponseException>()));
    });
  });

  group('contract', () {
    test('getById parses user 1', () async {
      final repo = repoWith((_) async => http.Response(user1, 200));

      final u = await repo.getById(1);

      expect(u.name, 'Leanne Graham');
    });

    test('"id" as a string → BadResponseException', () {
      final body = user1.replaceFirst('"id": 1', '"id": "1"');
      final repo = repoWith((_) async => http.Response(body, 200));

      expect(repo.getById(1), throwsA(isA<BadResponseException>()));
    });

    test('lat as a number → BadResponseException, not a crash', () {
      final repo = repoWith(
        (_) async => http.Response('[$user1NumberLat]', 200),
      );

      expect(
        repo.getAll(),
        throwsA(
          isA<BadResponseException>().having(
            (e) => e.detail,
            'detail',
            startsWith('users:'),
          ),
        ),
      );
    });

    test('create POSTs JSON and expects 201', () async {
      late http.Request sent;
      final repo = repoWith((r) async {
        sent = r;
        return http.Response(jsonEncode({...decode(r.body), 'id': 11}), 201);
      });

      final u = await repo.create(
        const User.draft(name: 'A B', username: 'ab', email: 'a@b.kz'),
      );

      expect(sent.method, 'POST');
      expect(sent.headers['Content-Type'], startsWith('application/json'));
      expect(u.id, 11);
    });
  });
}
