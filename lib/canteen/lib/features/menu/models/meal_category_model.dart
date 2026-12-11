import 'package:kbtu_canteen/core/json/json_read.dart';

class MealCategory {
  const MealCategory({required this.name, this.thumb});

  final String name;
  final String? thumb;

  factory MealCategory.fromJson(Map<String, dynamic> json) => MealCategory(
    name: json.req<String>('strCategory'),
    thumb: json.opt<String>('strCategoryThumb'),
  );

  Map<String, dynamic> toJson() => {
    'strCategory': name,
    'strCategoryThumb': thumb,
  };
}
