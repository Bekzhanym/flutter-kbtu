import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:week14/core/env.dart';
import 'package:week14/features/about/widgets/about_tile.dart';
import 'package:week14/features/settings/providers/settings_provider.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  static const mode = kReleaseMode
      ? 'release'
      : kProfileMode
      ? 'profile'
      : 'debug';

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late final Future<PackageInfo> _info = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: _info,
        builder: (context, snap) {
          final info = snap.data;
          final version = info == null
              ? '…'
              : '${info.version} (${info.buildNumber})';
          return ListView(
            children: [
              AboutTile(icon: Icons.tag, label: 'Version', value: version),
              const AboutTile(
                icon: Icons.build_outlined,
                label: 'Build mode',
                value: AboutScreen.mode,
              ),
              const AboutTile(
                icon: Icons.layers_outlined,
                label: 'Environment',
                value: Env.name,
              ),
              AboutTile(
                icon: Icons.public,
                label: 'API host',
                value: context.watch<SettingsProvider>().apiHost,
              ),
              const AboutTile(
                icon: Icons.storage_outlined,
                label: 'Repository',
                value: Env.useFakes ? 'fake (no network)' : 'http',
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Licences'),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Users',
                  applicationVersion: version,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
