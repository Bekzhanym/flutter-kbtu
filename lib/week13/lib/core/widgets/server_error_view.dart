import 'package:flutter/material.dart';
import 'package:week13/core/widgets/message_view.dart';

class ServerErrorView extends StatelessWidget {
  const ServerErrorView(this.status, {super.key, required this.onRetry});

  final int status;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => MessageView(
    icon: Icons.dns_outlined,
    title: 'Server error ($status)',
    message: 'Their server is having trouble. Try again in a moment.',
    onRetry: onRetry,
  );
}
