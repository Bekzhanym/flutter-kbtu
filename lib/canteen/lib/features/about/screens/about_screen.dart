import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/env.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:package_info_plus/package_info_plus.dart';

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

  static String _ordersHost(AppLocalizations l10n) =>
      Env.useFakes || Env.ordersHost.isEmpty ? l10n.hostFake : Env.ordersHost;

  Widget _row(IconData icon, String label, String value) => ListTile(
    leading: Icon(icon),
    title: Text(value),
    subtitle: Text(label),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.about)),
      body: FutureBuilder<PackageInfo>(
        future: _info,
        builder: (context, snap) {
          final info = snap.data;
          final version = info == null
              ? '…'
              : '${info.version} (${info.buildNumber})';
          return ListView(
            children: [
              _row(Icons.tag, l10n.version, version),
              _row(Icons.build_outlined, l10n.buildMode, _mode),
              _row(
                Icons.science_outlined,
                l10n.data,
                Env.useFakes ? l10n.dataFake : l10n.dataReal,
              ),
              _row(Icons.layers_outlined, l10n.environment, Env.name),
              _row(
                Icons.restaurant_menu,
                l10n.menuHost,
                Env.useFakes ? l10n.hostFake : Env.mealsHost,
              ),
              _row(Icons.cloud_outlined, l10n.ordersHost, _ordersHost(l10n)),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: Text(l10n.licences),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: l10n.appTitle,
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
