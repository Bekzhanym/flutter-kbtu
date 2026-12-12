import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:kbtu_canteen/features/settings/widgets/language_button.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _page = 0;

  static const _stepCount = 3;

  static List<(IconData, String, String)> _steps(AppLocalizations l10n) => [
    (Icons.restaurant_menu, l10n.onboardingMenuTitle, l10n.onboardingMenuText),
    (Icons.schedule, l10n.onboardingTimeTitle, l10n.onboardingTimeText),
    (
      Icons.shopping_bag_outlined,
      l10n.onboardingQueueTitle,
      l10n.onboardingQueueText,
    ),
  ];

  bool get _last => _page == _stepCount - 1;

  Future<void> _finish() async {
    await context.read<SettingsProvider>().markOnboardingSeen();
    if (!mounted) return;
    await Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  void _next() => _pages.nextPage(
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
  );

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        actions: [
          const LanguageButton(),
          TextButton(onPressed: _finish, child: Text(l10n.skip)),
        ],
      ),
      body: PageView(
        controller: _pages,
        onPageChanged: (p) => setState(() => _page = p),
        children: [
          for (final (icon, title, text) in _steps(l10n))
            _Step(icon: icon, title: title, text: text),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _last ? _finish : _next,
            child: Text(_last ? l10n.getStarted : l10n.next),
          ),
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.icon, required this.title, required this.text});

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(icon, size: 96, color: theme.colorScheme.primary),
            const SizedBox(height: 24),
            Text(
              title,
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
