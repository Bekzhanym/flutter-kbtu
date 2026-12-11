import 'package:kbtu_canteen/features/profile/models/student_profile_model.dart';
import 'package:kbtu_canteen/features/profile/repository/profile_repository.dart';

class FakeProfileRepository implements ProfileRepository {
  FakeProfileRepository([this.saved = StudentProfile.empty]);

  StudentProfile saved;

  @override
  Future<StudentProfile> load() async => saved;

  @override
  Future<void> save(StudentProfile profile) async => saved = profile;

  @override
  Future<String> savePhoto(String pickedPath) async => pickedPath;
}
