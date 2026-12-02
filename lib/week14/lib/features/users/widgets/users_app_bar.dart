import 'package:flutter/material.dart';
import 'package:week14/features/profile/screens/profile_screen.dart';
import 'package:week14/features/settings/screens/settings_screen.dart';

class UsersAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UsersAppBar({super.key, this.city});

  final String? city;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(city == null ? 'Users' : 'Users · $city'),
      actions: [
        IconButton(
          tooltip: 'Profile',
          icon: const Icon(Icons.account_circle_outlined),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
          ),
        ),
        IconButton(
          tooltip: 'Settings',
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
          ),
        ),
      ],
    );
  }
}
