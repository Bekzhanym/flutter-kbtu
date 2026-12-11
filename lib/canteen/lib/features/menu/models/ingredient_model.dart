import 'package:kbtu_canteen/core/json/json_read.dart';

class Ingredient {
  const Ingredient({required this.name, required this.measure});

  static const int maxSlots = 20;

  final String name;
  final String measure;

  static List<Ingredient> listFrom(Map<String, dynamic> json) => [
    for (var i = 1; i <= maxSlots; i++)
      if (_text(json, 'strIngredient$i') case final name?)
        Ingredient(name: name, measure: _text(json, 'strMeasure$i') ?? ''),
  ];

  static String? _text(Map<String, dynamic> json, String key) {
    final v = json.opt<String>(key)?.trim();
    return v == null || v.isEmpty ? null : v;
  }

  @override
  bool operator ==(Object other) =>
      other is Ingredient && other.name == name && other.measure == measure;

  @override
  int get hashCode => Object.hash(name, measure);
}
