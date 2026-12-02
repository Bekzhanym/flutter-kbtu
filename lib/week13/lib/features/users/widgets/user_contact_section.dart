import 'package:flutter/material.dart';
import 'package:week13/core/platform/open_uri.dart';
import 'package:week13/features/users/models/user_model.dart';
import 'package:week13/features/users/widgets/user_section_title.dart';

class UserContactSection extends StatelessWidget {
  const UserContactSection({super.key, required this.user});

  final User user;

  Future<void> _open(BuildContext context, Uri uri) async {
    final opened = await openUri(uri);
    if (opened || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('No app can open this.')));
  }

  @override
  Widget build(BuildContext context) {
    final website = user.website;
    return Column(
      children: [
        const UserSectionTitle('Contact'),
        ListTile(
          leading: const Icon(Icons.email_outlined),
          title: Text(user.email),
          subtitle: const Text('email'),
          trailing: const Icon(Icons.open_in_new),
          onTap: () => _open(context, Uri(scheme: 'mailto', path: user.email)),
        ),
        ListTile(
          leading: const Icon(Icons.phone),
          title: Text(user.phone.isEmpty ? '—' : user.phone),
          subtitle: Text('phone · digits: ${user.phoneDigits}'),
          trailing: const Icon(Icons.open_in_new),
          onTap: user.phoneDigits.isEmpty
              ? null
              : () =>
                    _open(context, Uri(scheme: 'tel', path: user.phoneDigits)),
        ),
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(website ?? '—'),
          subtitle: const Text('website'),
          trailing: website == null ? null : const Icon(Icons.open_in_new),
          onTap: website == null
              ? null
              : () => _open(context, Uri.parse('https://$website')),
        ),
      ],
    );
  }
}
