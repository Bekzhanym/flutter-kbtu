import 'package:flutter_test/flutter_test.dart';
import 'package:week13/core/errors/api_exception.dart';
import 'package:week13/features/users/providers/users_provider.dart';

import '../../../fakes/fake_user_repository.dart';

void main() {
  group('load', () {
    test('items from the repository', () async {
      final p = UsersProvider(FakeUserRepository());

      await p.load();

      expect(p.items, hasLength(2));
      expect(p.loading, isFalse);
      expect(p.error, isNull);
    });

    test('NoConnection sets error', () async {
      final p = UsersProvider(FakeUserRepository(fail: true));

      await p.load();

      expect(p.error, isA<NoConnectionException>());
      expect(p.loading, isFalse);
    });
  });

  group('cities', () {
    late UsersProvider p;

    setUp(() async {
      p = UsersProvider(FakeUserRepository());
      await p.load();
    });

    test('cities are sorted and unique', () {
      expect(p.cities, ['Almaty', 'Astana']);
    });

    test('inCity(null) is everyone, inCity(city) filters', () {
      expect(p.inCity(null), hasLength(2));
      expect(p.inCity('Almaty').map((u) => u.id), [1]);
      expect(p.inCity('Shymkent'), isEmpty);
    });
  });
}
