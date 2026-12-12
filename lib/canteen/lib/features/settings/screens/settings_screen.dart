import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/app_language.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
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
      title: context.l10n.signOutTitle,
      message: context.l10n.signOutText,
      confirmLabel: context.l10n.signOut,
    );
    if (!yes || !context.mounted) return;
    await context.read<AuthProvider>().logout();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = context.watch<SettingsProvider>();
    final profile = context.watch<ProfileProvider>().profile;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: ListView(
        children: [
          SectionTitle(l10n.profile),
          ListTile(
            leading: StudentAvatar(profile: profile),
            title: Text(
              profile.isFilled ? profile.name : l10n.fillProfile,
            ),
            subtitle: Text(
              profile.isFilled ? profile.studentId : l10n.profileHint,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.profile),
          ),
          SectionTitle(l10n.appearance),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: Text(l10n.darkMode),
            value: settings.dark,
            onChanged: (v) => context.read<SettingsProvider>().setDark(v),
          ),
          SectionTitle(l10n.language),
          for (final language in AppLanguage.values)
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(language.title),
              selected: language == settings.language,
              trailing: language == settings.language
                  ? const Icon(Icons.check)
                  : null,
              onTap: () =>
                  context.read<SettingsProvider>().setLanguage(language),
            ),
          SectionTitle(l10n.app),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.about),
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.about),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(l10n.signOut),
            onTap: () => _signOut(context),
          ),
        ],
      ),
    );
  }
}
