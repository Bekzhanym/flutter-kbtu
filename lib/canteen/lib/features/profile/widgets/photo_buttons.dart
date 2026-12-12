import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/snackbar/app_snackbar.dart';
import 'package:kbtu_canteen/features/profile/providers/profile_provider.dart';
import 'package:kbtu_canteen/features/profile/widgets/camera_settings_dialog.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class PhotoButtons extends StatefulWidget {
  const PhotoButtons({super.key});

  @override
  State<PhotoButtons> createState() => _PhotoButtonsState();
}

class _PhotoButtonsState extends State<PhotoButtons> {
  final _picker = ImagePicker();

  Future<void> _pick(ImageSource source) async {
    final profile = context.read<ProfileProvider>();
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (file == null || !mounted) return;
      await profile.setPhoto(file.path);
    } on PlatformException catch (e) {
      if (!mounted) return;
      _say(
        e.code == 'no_available_camera'
            ? context.l10n.noCamera
            : context.l10n.pickerFailed,
      );
    }
  }

  Future<void> _takePhoto() async {
    final status = await Permission.camera.request();
    if (!mounted) return;
    switch (status) {
      case PermissionStatus.granted:
      case PermissionStatus.limited:
      case PermissionStatus.provisional:
        await _pick(ImageSource.camera);
      case PermissionStatus.denied:
        _say(context.l10n.cameraDenied);
      case PermissionStatus.permanentlyDenied:
        final open = await showCameraSettingsDialog(context);
        if (open) await openAppSettings();
      case PermissionStatus.restricted:
        _say(context.l10n.cameraRestricted);
    }
  }

  void _say(String text) => AppSnackbar.of(context).error(text);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        FilledButton.tonalIcon(
          onPressed: _takePhoto,
          icon: const Icon(Icons.photo_camera_outlined),
          label: Text(context.l10n.takePhoto),
        ),
        OutlinedButton.icon(
          onPressed: () => _pick(ImageSource.gallery),
          icon: const Icon(Icons.photo_library_outlined),
          label: Text(context.l10n.choosePhoto),
        ),
      ],
    );
  }
}
