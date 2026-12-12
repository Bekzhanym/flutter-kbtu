import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/app_language.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.select<SettingsProvider, AppLanguage>(
      (s) => s.language,
    );
    final other = current == AppLanguage.kk ? AppLanguage.en : AppLanguage.kk;
    return TextButton.icon(
      onPressed: () => context.read<SettingsProvider>().setLanguage(other),
      icon: const Icon(Icons.language),
      label: Text(other.title),
    );
  }
}
