import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/core/api/api_exception_message.dart';
import 'package:trip_planner/core/routes/app_routes.dart';
import 'package:trip_planner/features/auth/providers/auth_provider.dart';
import 'package:trip_planner/features/auth/repository/fake_auth_repository.dart';
import 'package:trip_planner/features/auth/validation/auth_validators.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();
  bool _hidden = true;

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    final ok = await context.read<AuthProvider>().login(
      _email.text,
      _password.text,
    );
    if (!ok || !mounted) return;
    await Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  String _errorText(ApiException e) =>
      e is UnauthorizedException ? 'Wrong email or password.' : e.message;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final error = auth.error;
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Form(
        key: _form,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _emailField(),
            const SizedBox(height: 16),
            _passwordField(),
            if (error != null) ...[
              const SizedBox(height: 16),
              Text(
                _errorText(error),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: auth.loading ? null : _submit,
              child: auth.loading
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Sign in'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emailField() => TextFormField(
    controller: _email,
    validator: AuthValidators.email,
    keyboardType: TextInputType.emailAddress,
    textInputAction: TextInputAction.next,
    autofillHints: const [AutofillHints.email],
    onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
    decoration: const InputDecoration(
      labelText: 'Email',
      prefixIcon: Icon(Icons.alternate_email),
      border: OutlineInputBorder(),
    ),
  );

  Widget _passwordField() => TextFormField(
    controller: _password,
    focusNode: _passwordFocus,
    obscureText: _hidden,
    validator: AuthValidators.password,
    textInputAction: TextInputAction.done,
    onFieldSubmitted: (_) => _submit(),
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
    decoration: InputDecoration(
      labelText: 'Password',
      helperText:
          'Demo sign-in: any password of '
          '${FakeAuthRepository.minPasswordLength}+ characters',
      prefixIcon: const Icon(Icons.lock_outline),
      border: const OutlineInputBorder(),
      suffixIcon: IconButton(
        tooltip: _hidden ? 'Show' : 'Hide',
        icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
        onPressed: () => setState(() => _hidden = !_hidden),
      ),
    ),
  );
}
