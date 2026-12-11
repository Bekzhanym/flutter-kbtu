import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:trip_planner/core/json/json_path_exception.dart';
import 'package:trip_planner/core/json/json_read.dart';
import 'package:trip_planner/features/countries/models/country_model.dart';

class CountriesCache {
  CountriesCache({Future<Directory> Function()? directory})
    : _directory = directory ?? getApplicationDocumentsDirectory;

  static const fileName = 'countries.json';

  final Future<Directory> Function() _directory;

  Future<File> _file() async => File('${(await _directory()).path}/$fileName');

  Future<void> save(List<Country> countries) async {
    final file = await _file();
    await file.writeAsString(
      jsonEncode([for (final c in countries) c.toJson()]),
    );
  }

  Future<List<Country>?> load() async {
    final file = await _file();
    if (!await file.exists()) return null;
    try {
      final json = jsonDecode(await file.readAsString());
      if (json is! List) return null;
      return [for (final e in json) Country.fromJson(asObject(e))];
    } on FormatException {
      return null;
    } on JsonPathException {
      return null;
    }
  }
}
