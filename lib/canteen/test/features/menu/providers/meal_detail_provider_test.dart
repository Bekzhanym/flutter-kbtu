import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/providers/meal_detail_provider.dart';
import 'package:kbtu_canteen/features/menu/repository/fake_meal_repository.dart';

void main() {
  test(
    'a preview from the list is shown, then replaced by the full meal',
    () async {
      final repo = FakeMealRepository();
      const preview = Meal(id: '52795', name: 'Chicken Handi', thumb: 't.jpg');
      final detail = MealDetailProvider(repo, '52795', preview: preview);

      expect(detail.meal?.isFull, isFalse);
      await detail.loadIfNeeded();

      expect(repo.calls, ['id:52795']);
      expect(detail.meal?.isFull, isTrue);
      expect(detail.meal?.ingredients, isNotEmpty);
    },
  );

  test('an unknown id ends in NotFoundException', () async {
    final detail = MealDetailProvider(FakeMealRepository(), '1');

    await detail.load();

    expect(detail.error, isA<NotFoundException>());
    expect(detail.loading, isFalse);
  });
}
