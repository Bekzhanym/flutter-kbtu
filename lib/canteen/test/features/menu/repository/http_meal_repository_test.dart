import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kbtu_canteen/core/api/api_client.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/repository/http_meal_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/menu_cache.dart';

import '../models/meal_model_test.dart' show chickenHandi, filterItem;

http.Response _ok(Object body) =>
    http.Response.bytes(utf8.encode(jsonEncode(body)), 200);

void main() {
  late Directory dir;
  late Uri sent;
  var online = true;
  late Object Function(Uri url) reply;

  HttpMealRepository repo() => HttpMealRepository(
    ApiClient(
      MockClient((r) async {
        sent = r.url;
        if (!online) throw const SocketException('airplane mode');
        return _ok(reply(r.url));
      }),
      host: 'www.themealdb.com',
      basePath: '/api/json/v1/1',
    ),
    MenuCache(
      directory: () async => dir,
      now: () => DateTime.utc(2026, 12, 10, 12),
    ),
  );

  setUp(() async {
    online = true;
    dir = await Directory.systemTemp.createTemp('menu_repo_');
  });

  tearDown(() => dir.delete(recursive: true));

  test('search sends ?s= with the trimmed query and reads meals', () async {
    reply = (_) => {
      'meals': [chickenHandi()],
    };

    final result = await repo().search('  chick ');

    expect(sent.path, '/api/json/v1/1/search.php');
    expect(sent.queryParameters, {'s': 'chick'});
    expect(result.items.single.name, 'Chicken Handi');
    expect(result.fromCache, isFalse);
  });

  test('"meals": null means nothing found, not an error', () async {
    reply = (_) => {'meals': null};

    final result = await repo().search('zzzz');

    expect(result.items, isEmpty);
  });

  test('byId with "meals": null is NotFoundException', () async {
    reply = (_) => {'meals': null};

    expect(repo().byId('1'), throwsA(isA<NotFoundException>()));
  });

  test('a broken item is BadResponseException naming the path', () async {
    reply = (_) => {
      'meals': [
        {'idMeal': 1},
      ],
    };

    expect(
      repo().search('x'),
      throwsA(
        isA<BadResponseException>().having(
          (e) => e.detail,
          'detail',
          contains('meals[0].idMeal'),
        ),
      ),
    );
  });

  test(
    'byCategory fills the category and offline returns the saved list',
    () async {
      reply = (_) => {
        'meals': [filterItem()],
      };
      final r = repo();

      final live = await r.byCategory('Chicken');
      expect(sent.queryParameters, {'c': 'Chicken'});
      expect(live.items.single.category, 'Chicken');

      online = false;
      final saved = await r.byCategory('Chicken');
      expect(saved.fromCache, isTrue);
      expect(saved.savedAt, DateTime.utc(2026, 12, 10, 12));
      expect(saved.items.single.name, 'Ayam Percik');
    },
  );

  test('offline with nothing saved is NoConnectionException', () async {
    online = false;

    expect(repo().byCategory('Beef'), throwsA(isA<NoConnectionException>()));
    expect(repo().categories(), throwsA(isA<NoConnectionException>()));
  });

  test('categories are saved and come back offline', () async {
    reply = (_) => {
      'categories': [
        {'strCategory': 'Beef', 'strCategoryThumb': 'b.png'},
      ],
    };
    final r = repo();
    await r.categories();

    online = false;
    final saved = await r.categories();

    expect(saved.single.name, 'Beef');
  });
}
