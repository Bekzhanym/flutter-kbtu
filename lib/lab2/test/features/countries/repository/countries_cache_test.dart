import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:trip_planner/core/api/api_client.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/features/countries/models/country_region.dart';
import 'package:trip_planner/features/countries/repository/countries_cache.dart';
import 'package:trip_planner/features/countries/repository/http_country_repository.dart';

import '../models/country_model_test.dart' show canada;

void main() {
  late Directory dir;
  late HttpCountryRepository repo;
  late Uri sent;
  var online = true;

  setUp(() async {
    online = true;
    dir = await Directory.systemTemp.createTemp('countries_cache_');
    repo = HttpCountryRepository(
      ApiClient(
        MockClient((r) async {
          sent = r.url;
          if (!online) throw const SocketException('airplane mode');
          final body = jsonEncode({
            'data': {
              'objects': [canada()],
              'meta': {'total': 30, 'more': true},
            },
          });
          return http.Response.bytes(utf8.encode(body), 200);
        }),
        host: 'api.restcountries.com',
        basePath: '/countries/v5',
      ),
      CountriesCache(directory: () async => dir),
    );
  });

  tearDown(() => dir.delete(recursive: true));

  test('online: fresh page, saved to countries.json', () async {
    final page = await repo.search();
    expect(page.fromCache, isFalse);
    expect(File('${dir.path}/countries.json').existsSync(), isTrue);
  });

  test('offline after a good load: the saved list with the flag', () async {
    await repo.search();
    online = false;
    final page = await repo.search();
    expect(page.fromCache, isTrue);
    expect(page.hasMore, isFalse);
    expect(page.items.single.alpha3, 'CAN');
  });

  test('offline with nothing saved: rethrow, the honest offline view', () {
    online = false;
    expect(repo.search(), throwsA(isA<NoConnectionException>()));
  });

  test('offline while loading more: rethrow, no fake page', () async {
    await repo.search();
    online = false;
    expect(repo.search(offset: 25), throwsA(isA<NoConnectionException>()));
  });

  test('a broken file counts as nothing saved', () async {
    await File('${dir.path}/countries.json').writeAsString('[{"x": 1}]');
    online = false;
    expect(repo.search(), throwsA(isA<NoConnectionException>()));
  });

  test('the region goes to the API as its own filter', () async {
    await repo.search(region: CountryRegion.europe);
    expect(sent.queryParameters['region'], 'Europe');
  });
}
