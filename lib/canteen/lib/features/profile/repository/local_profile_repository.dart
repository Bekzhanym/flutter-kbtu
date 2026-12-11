import 'dart:convert';
import 'dart:io';

import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/core/json/json_read.dart';
import 'package:kbtu_canteen/core/storage/storage_keys.dart';
import 'package:kbtu_canteen/features/profile/models/student_profile_model.dart';
import 'package:kbtu_canteen/features/profile/repository/profile_repository.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalProfileRepository implements ProfileRepository {
  LocalProfileRepository(
    this._prefs, {
    Future<Directory> Function()? directory,
  }) : _directory = directory ?? getApplicationDocumentsDirectory;

  static const photoFileName = 'student_photo.jpg';

  final SharedPreferencesAsync _prefs;
  final Future<Directory> Function() _directory;

  @override
  Future<StudentProfile> load() async {
    final raw = await _prefs.getString(StorageKeys.profile);
    if (raw == null) return StudentProfile.empty;
    try {
      final profile = StudentProfile.fromJson(asObject(jsonDecode(raw)));
      final photo = profile.photoPath;
      if (photo != null && !await File(photo).exists()) {
        return StudentProfile(name: profile.name, studentId: profile.studentId);
      }
      return profile;
    } on FormatException {
      return StudentProfile.empty;
    } on JsonPathException {
      return StudentProfile.empty;
    }
  }

  @override
  Future<void> save(StudentProfile profile) =>
      _prefs.setString(StorageKeys.profile, jsonEncode(profile.toJson()));

  @override
  Future<String> savePhoto(String pickedPath) async {
    final target = File('${(await _directory()).path}/$photoFileName');
    await File(pickedPath).copy(target.path);
    return target.path;
  }
}
