import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/widgets/confirm_dialog.dart';
import 'package:kbtu_canteen/core/widgets/section_title.dart';
import 'package:kbtu_canteen/features/auth/providers/auth_provider.dart';
import 'package:kbtu_canteen/features/profile/providers/profile_provider.dart';
import 'package:kbtu_canteen/features/profile/widgets/student_avatar.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Sign out?',
      message: 'You will need to sign in again to see your orders.',
      confirmLabel: 'Sign out',
    );
    if (!yes || !context.mounted) return;
    await context.read<AuthProvider>().logout();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final profile = context.watch<ProfileProvider>().profile;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const SectionTitle('Profile'),
          ListTile(
            leading: StudentAvatar(profile: profile),
            title: Text(
              profile.isFilled ? profile.name : 'Fill in your profile',
            ),
            subtitle: Text(
              profile.isFilled ? profile.studentId : 'Name, student ID, photo',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.profile),
          ),
          const SectionTitle('Appearance'),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark mode'),
            value: settings.dark,
            onChanged: (v) => context.read<SettingsProvider>().setDark(v),
          ),
          const SectionTitle('App'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.about),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () => _signOut(context),
          ),
        ],
      ),
    );
  }
}
