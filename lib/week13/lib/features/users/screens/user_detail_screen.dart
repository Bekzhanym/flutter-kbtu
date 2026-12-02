import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:week13/features/auth/providers/auth_provider.dart';
import 'package:week13/features/users/models/user_model.dart';
import 'package:week13/features/users/widgets/user_contact_section.dart';
import 'package:week13/features/users/widgets/user_section_title.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  Future<void> _copyToken(BuildContext context) async {
    final token = context.read<AuthProvider>().token;
    if (token == null) return;
    await Clipboard.setData(ClipboardData(text: token));
    if (!context.mounted) return;
    _say(context, 'Token copied to clipboard.');
  }

  void _say(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final a = user.address;
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        children: [
          const UserSectionTitle('Account'),
          ListTile(
            leading: const Icon(Icons.tag),
            title: Text('${user.id}'),
            subtitle: const Text('id'),
          ),
          ListTile(
            leading: const Icon(Icons.alternate_email),
            title: Text(user.username),
            subtitle: const Text('username'),
          ),
          if (kDebugMode)
            ListTile(
              leading: const Icon(Icons.key_outlined),
              title: const Text('Copy token to clipboard'),
              subtitle: const Text('debug only'),
              onTap: () => _copyToken(context),
            ),
          UserContactSection(user: user),
          const UserSectionTitle('Address'),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: Text('${a.street}, ${a.suite}'),
            subtitle: Text('${a.city} ${a.zipcode}'),
          ),
          ListTile(
            leading: const Icon(Icons.place_outlined),
            title: Text('${a.geo.lat}, ${a.geo.lng}'),
            subtitle: const Text('geo (lat, lng)'),
          ),
          const UserSectionTitle('Company'),
          ListTile(
            leading: const Icon(Icons.business),
            title: Text(user.company.name.isEmpty ? '—' : user.company.name),
            subtitle: Text(user.company.catchPhrase),
          ),
        ],
      ),
    );
  }
}
