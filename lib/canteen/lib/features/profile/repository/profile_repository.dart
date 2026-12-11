import 'package:kbtu_canteen/features/profile/models/student_profile_model.dart';

abstract interface class ProfileRepository {
  Future<StudentProfile> load();

  Future<void> save(StudentProfile profile);

  Future<String> savePhoto(String pickedPath);
}
