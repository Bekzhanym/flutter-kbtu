import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:trip_planner/core/env.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late final Future<PackageInfo> _info = PackageInfo.fromPlatform();

  static String get _mode => kReleaseMode
      ? 'release'
      : kProfileMode
      ? 'profile'
      : 'debug';

  Widget _row(IconData icon, String label, String value) => ListTile(
    leading: Icon(icon),
    title: Text(value),
    subtitle: Text(label),
  );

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
              _row(Icons.tag, 'Version', version),
              _row(Icons.build_outlined, 'Build mode', _mode),
              _row(Icons.layers_outlined, 'Environment', Env.name),
              _row(Icons.public, 'Catalogue host', Env.countriesHost),
              _row(
                Icons.cloud_outlined,
                'Trips host',
                Env.useFakes || Env.tripsHost.isEmpty
                    ? 'fake (offline)'
                    : Env.tripsHost,
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Licences'),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Trip Planner',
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
