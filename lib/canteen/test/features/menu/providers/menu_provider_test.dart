import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/providers/menu_provider.dart';
import 'package:kbtu_canteen/features/menu/repository/fake_meal_repository.dart';

const _debounce = Duration(milliseconds: 20);

Future<void> _afterDebounce() => Future<void>.delayed(_debounce * 3);

void main() {
  test('load fetches the categories, then the first category', () async {
    final repo = FakeMealRepository();
    final menu = MenuProvider(repo);

    await menu.load();

    expect(repo.calls, ['categories', 'category:Chicken']);
    expect(menu.category, 'Chicken');
    expect(menu.items.map((m) => m.category).toSet(), {'Chicken'});
    expect(menu.loading, isFalse);
    expect(menu.error, isNull);
  });

  test('a saved category is used when it still exists', () async {
    final menu = MenuProvider(FakeMealRepository(), category: 'Dessert');
    await menu.load();
    expect(menu.category, 'Dessert');

    final unknown = MenuProvider(FakeMealRepository(), category: 'Pizza');
    await unknown.load();
    expect(unknown.category, 'Chicken');
  });

  test('an error is kept and Retry clears it', () async {
    final repo = FakeMealRepository(failWith: const ServerException(503));
    final menu = MenuProvider(repo);

    await menu.load();
    expect(menu.error, isA<ServerException>());
    expect(menu.items, isEmpty);

    repo.failWith = null;
    await menu.load();
    expect(menu.error, isNull);
    expect(menu.items, isNotEmpty);
  });

  test('typing fast sends one search after the pause', () async {
    final repo = FakeMealRepository();
    final menu = MenuProvider(repo, debounce: _debounce);
    await menu.load();
    repo.calls.clear();

    menu
      ..onQueryChanged('a')
      ..onQueryChanged('al')
      ..onQueryChanged(' alf ');
    expect(repo.calls, isEmpty);
    await _afterDebounce();

    expect(repo.calls, ['search:alf']);
    expect(menu.items.single.name, 'Alfajores');
  });

  test('picking a category clears the search', () async {
    final repo = FakeMealRepository();
    final menu = MenuProvider(repo, debounce: _debounce);
    await menu.load();
    menu.onQueryChanged('chicken');
    await _afterDebounce();

    await menu.selectCategory('Beef');

    expect(menu.query, isEmpty);
    expect(menu.isSearching, isFalse);
    expect(menu.items.map((m) => m.category).toSet(), {'Beef'});
  });

  test(
    'a slow answer for an old request does not overwrite a newer one',
    () async {
      final repo = FakeMealRepository(delay: const Duration(milliseconds: 30));
      final menu = MenuProvider(repo);
      await menu.load();

      final old = menu.selectCategory('Beef');
      await menu.selectCategory('Dessert');
      await old;

      expect(menu.category, 'Dessert');
      expect(menu.items.map((m) => m.category).toSet(), {'Dessert'});
    },
  );
}
