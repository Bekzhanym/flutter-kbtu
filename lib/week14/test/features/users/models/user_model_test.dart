import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:week14/features/users/models/geo_model.dart';
import 'package:week14/features/users/models/user_model.dart';

import '../../../fakes/user1_json.dart';

void main() {
  group('User.fromJson', () {
    test('the real JSON of user 1 parses', () {
      final json = decode(user1);

      final u = User.fromJson(json);

      expect(u.name, 'Leanne Graham');
      expect(u.address.city, 'Gwenborough');
      expect(u.address.geo.lat, -37.3159);
    });

    test('"id" as a string is a TypeError', () {
      final json = decode(user1.replaceFirst('"id": 1', '"id": "1"'));

      expect(() => User.fromJson(json), throwsA(isA<TypeError>()));
    });

    test('toJson round-trips', () {
      final u = User.fromJson(decode(user1));

      final again = User.fromJson(decode(jsonEncode(u.toJson())));

      expect(again.toJson(), u.toJson());
    });

    test('website may be null', () {
      final json = {...decode(user1), 'website': null};

      expect(User.fromJson(json).website, isNull);
    });

    test('phoneDigits keeps only digits and plus', () {
      expect(User.fromJson(decode(user1)).phoneDigits, '1770736803156442');
    });
  });

  group('Geo.fromJson', () {
    test('lat as a number is a TypeError', () {
      final geo = (decode(user1NumberLat)['address'] as Map)['geo'];
      final json = geo as Map<String, dynamic>;

      expect(() => Geo.fromJson(json), throwsA(isA<TypeError>()));
    });
  });
}
