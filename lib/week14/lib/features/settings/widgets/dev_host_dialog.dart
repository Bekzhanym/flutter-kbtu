import 'package:flutter/material.dart';

class DevHostDialog extends StatefulWidget {
  const DevHostDialog({super.key, required this.current});

  final String current;

  @override
  State<DevHostDialog> createState() => _DevHostDialogState();
}

class _DevHostDialogState extends State<DevHostDialog> {
  late final _host = TextEditingController(text: widget.current);

  @override
  void dispose() {
    _host.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('API host'),
      content: TextField(
        controller: _host,
        autofocus: true,
        keyboardType: TextInputType.url,
        decoration: const InputDecoration(
          hintText: 'jsonplaceholder.typicode.com',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(''),
          child: const Text('Reset'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_host.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
