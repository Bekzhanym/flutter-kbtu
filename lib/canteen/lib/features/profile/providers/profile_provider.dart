import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:kbtu_canteen/features/profile/models/student_profile_model.dart';
import 'package:kbtu_canteen/features/profile/repository/profile_repository.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileProvider(this._repo);

  final ProfileRepository _repo;

  StudentProfile profile = StudentProfile.empty;
  bool saving = false;

  Future<void> load() async {
    profile = await _repo.load();
    notifyListeners();
  }

  Future<void> save({required String name, required String studentId}) async {
    if (saving) return;
    saving = true;
    notifyListeners();
    try {
      final next = profile.copyWith(
        name: name.trim(),
        studentId: studentId.trim().toUpperCase(),
      );
      await _repo.save(next);
      profile = next;
    } finally {
      saving = false;
      notifyListeners();
    }
  }

  Future<void> setPhoto(String pickedPath) async {
    final path = await _repo.savePhoto(pickedPath);
    await FileImage(File(path)).evict();
    profile = profile.copyWith(photoPath: path);
    await _repo.save(profile);
    notifyListeners();
  }
}
