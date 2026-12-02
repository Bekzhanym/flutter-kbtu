import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week13/features/settings/providers/settings_provider.dart';
import 'package:week13/features/users/screens/new_user_screen.dart';
import 'package:week13/features/users/widgets/users_app_bar.dart';
import 'package:week13/features/users/widgets/users_body.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final city = context.watch<SettingsProvider>().city;
    return Scaffold(
      appBar: UsersAppBar(city: city),
      body: const UsersBody(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const NewUserScreen()),
        ),
        icon: const Icon(Icons.person_add),
        label: const Text('New user'),
      ),
    );
  }
}
