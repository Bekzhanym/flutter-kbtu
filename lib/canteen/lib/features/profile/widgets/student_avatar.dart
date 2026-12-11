import 'dart:io';

import 'package:flutter/material.dart';
import 'package:kbtu_canteen/features/profile/models/student_profile_model.dart';

class StudentAvatar extends StatelessWidget {
  const StudentAvatar({super.key, required this.profile, this.radius = 24});

  final StudentProfile profile;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final path = profile.photoPath;
    final initials = profile.initials;
    return CircleAvatar(
      radius: radius,
      backgroundImage: path == null ? null : FileImage(File(path)),
      child: path != null
          ? null
          : initials.isEmpty
          ? Icon(Icons.person, size: radius)
          : Text(initials),
    );
  }
}
