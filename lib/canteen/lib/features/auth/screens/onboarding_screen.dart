import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _page = 0;

  static const _steps = [
    (
      Icons.restaurant_menu,
      'Today\'s menu',
      'Browse the KBTU canteen menu by category or search a dish by name.',
    ),
    (
      Icons.schedule,
      'Order for a time',
      'Pick a dish, choose how many and when you will come between classes.',
    ),
    (
      Icons.shopping_bag_outlined,
      'Skip the queue',
      'Your order waits for you at the counter. Change or cancel it any time.',
    ),
  ];

  bool get _last => _page == _steps.length - 1;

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
    return Scaffold(
      appBar: AppBar(
        actions: [TextButton(onPressed: _finish, child: const Text('Skip'))],
      ),
      body: PageView(
        controller: _pages,
        onPageChanged: (p) => setState(() => _page = p),
        children: [
          for (final (icon, title, text) in _steps)
            _Step(icon: icon, title: title, text: text),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _last ? _finish : _next,
            child: Text(_last ? 'Get started' : 'Next'),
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
            Text(title, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
