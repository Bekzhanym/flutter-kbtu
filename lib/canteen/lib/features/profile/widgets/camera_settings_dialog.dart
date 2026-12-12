import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';

Future<bool> showCameraSettingsDialog(BuildContext context) async {
  final open = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.no_photography_outlined),
      title: Text(context.l10n.cameraOffTitle),
      content: Text(context.l10n.cameraOffText),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.notNow),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.openSettings),
        ),
      ],
    ),
  );
  return open ?? false;
}
