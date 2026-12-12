import 'package:flutter/widgets.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class AppSnackbar {
  AppSnackbar.of(BuildContext context)
    : _overlay = Overlay.of(context, rootOverlay: true);

  final OverlayState _overlay;

  void success(String message) =>
      _show(CustomSnackBar.success(message: message));

  void error(String message) => _show(CustomSnackBar.error(message: message));

  void info(String message) => _show(CustomSnackBar.info(message: message));

  void _show(Widget snackBar) {
    if (!_overlay.mounted) return;
    showTopSnackBar(
      _overlay,
      Semantics(liveRegion: true, child: snackBar),
      displayDuration: const Duration(seconds: 3),
    );
  }
}
