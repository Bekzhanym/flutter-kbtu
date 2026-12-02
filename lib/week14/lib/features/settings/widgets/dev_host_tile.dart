import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week14/features/settings/providers/settings_provider.dart';
import 'package:week14/features/settings/widgets/dev_host_dialog.dart';

class DevHostTile extends StatelessWidget {
  const DevHostTile({super.key});

  Future<void> _edit(BuildContext context) async {
    final settings = context.read<SettingsProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final host = await showDialog<String>(
      context: context,
      builder: (_) => DevHostDialog(current: settings.apiHost),
    );
    if (host == null) return;
    await settings.setDevHost(host);
    messenger.showSnackBar(
      const SnackBar(content: Text('Saved. Restart the app to use it.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.developer_mode),
      title: const Text('Developer: API host'),
      subtitle: Text(context.watch<SettingsProvider>().apiHost),
      onTap: () => _edit(context),
    );
  }
}
