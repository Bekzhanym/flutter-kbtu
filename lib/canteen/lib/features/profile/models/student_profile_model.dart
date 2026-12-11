import 'package:kbtu_canteen/core/json/json_read.dart';

class StudentProfile {
  const StudentProfile({this.name = '', this.studentId = '', this.photoPath});

  static const empty = StudentProfile();

  final String name;
  final String studentId;
  final String? photoPath;

  bool get isFilled => name.isNotEmpty && studentId.isNotEmpty;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  factory StudentProfile.fromJson(Map<String, dynamic> json) => StudentProfile(
    name: json.opt<String>('name') ?? '',
    studentId: json.opt<String>('studentId') ?? '',
    photoPath: json.opt<String>('photoPath'),
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'studentId': studentId,
    'photoPath': photoPath,
  };

  StudentProfile copyWith({
    String? name,
    String? studentId,
    String? photoPath,
  }) => StudentProfile(
    name: name ?? this.name,
    studentId: studentId ?? this.studentId,
    photoPath: photoPath ?? this.photoPath,
  );
}
