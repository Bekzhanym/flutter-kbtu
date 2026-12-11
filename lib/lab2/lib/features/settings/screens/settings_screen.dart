import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/core/routes/app_routes.dart';
import 'package:trip_planner/core/widgets/confirm_dialog.dart';
import 'package:trip_planner/core/widgets/section_title.dart';
import 'package:trip_planner/features/auth/providers/auth_provider.dart';
import 'package:trip_planner/features/countries/models/country_region.dart';
import 'package:trip_planner/features/countries/providers/countries_provider.dart';
import 'package:trip_planner/features/profile/widgets/profile_photo_section.dart';
import 'package:trip_planner/features/settings/providers/settings_provider.dart';
import 'package:trip_planner/features/settings/widgets/region_field.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _setRegion(BuildContext context, CountryRegion? r) async {
    final countries = context.read<CountriesProvider>();
    await context.read<SettingsProvider>().setRegion(r);
    await countries.setRegion(r);
  }

  Future<void> _signOut(BuildContext context) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Sign out?',
      message: 'You will need to sign in again to see your trips.',
      confirmLabel: 'Sign out',
    );
    if (!yes || !context.mounted) return;
    await context.read<AuthProvider>().logout();
    if (!context.mounted) return;
    await Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const SectionTitle('Profile'),
          const ProfilePhotoSection(),
          const SectionTitle('Appearance'),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark mode'),
            value: settings.dark,
            onChanged: (v) => context.read<SettingsProvider>().setDark(v),
          ),
          const SectionTitle('Catalogue'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: RegionField(
              value: settings.region,
              onChanged: (r) => _setRegion(context, r),
            ),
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
