import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/snackbar/app_snackbar.dart';
import 'package:kbtu_canteen/features/profile/providers/profile_provider.dart';
import 'package:kbtu_canteen/features/profile/validation/profile_validators.dart';
import 'package:kbtu_canteen/features/profile/widgets/photo_buttons.dart';
import 'package:kbtu_canteen/features/profile/widgets/student_avatar.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _profile = context.read<ProfileProvider>().profile;
  late final _name = TextEditingController(text: _profile.name);
  late final _studentId = TextEditingController(text: _profile.studentId);

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    await context.read<ProfileProvider>().save(
      name: _name.text,
      studentId: _studentId.text,
    );
    if (!mounted) return;
    AppSnackbar.of(context).success(context.l10n.profileSaved);
  }

  @override
  void dispose() {
    _name.dispose();
    _studentId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<ProfileProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.studentProfile)),
      body: Form(
        key: _form,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            Center(child: StudentAvatar(profile: p.profile, radius: 56)),
            const SizedBox(height: 16),
            const PhotoButtons(),
            const SizedBox(height: 24),
            _field(
              _name,
              l10n.fullName,
              Icons.badge_outlined,
              (v) => ProfileValidators.name(l10n, v),
            ),
            const SizedBox(height: 16),
            _field(
              _studentId,
              l10n.studentId,
              Icons.numbers,
              (v) => ProfileValidators.studentId(l10n, v),
              caps: TextCapitalization.characters,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: p.saving ? null : _save,
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon,
    String? Function(String?) validator, {
    TextCapitalization caps = TextCapitalization.words,
  }) => TextFormField(
    controller: controller,
    validator: validator,
    textCapitalization: caps,
    textInputAction: TextInputAction.next,
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: const OutlineInputBorder(),
    ),
  );
}
