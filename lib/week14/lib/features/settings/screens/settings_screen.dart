import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week14/features/about/screens/about_screen.dart';
import 'package:week14/features/auth/providers/auth_provider.dart';
import 'package:week14/features/settings/providers/settings_provider.dart';
import 'package:week14/features/settings/widgets/dev_host_tile.dart';
import 'package:week14/features/users/providers/users_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final cities = context.watch<UsersProvider>().cities;
    final city = settings.city;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark mode'),
            value: settings.dark,
            onChanged: (v) => context.read<SettingsProvider>().setDark(v),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<String?>(
              initialValue: cities.contains(city) ? city : null,
              decoration: const InputDecoration(
                labelText: 'City filter',
                prefixIcon: Icon(Icons.location_city),
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('All cities')),
                for (final c in cities)
                  DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (c) => context.read<SettingsProvider>().setCity(c),
            ),
          ),
          const Divider(),
          if (kDebugMode) const DevHostTile(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () async {
              final auth = context.read<AuthProvider>();
              Navigator.of(context).popUntil((route) => route.isFirst);
              await auth.logout();
            },
          ),
        ],
      ),
    );
  }
}
