import 'package:flutter/material.dart';
import 'package:week13/core/widgets/message_view.dart';

class NotAvailableView extends StatelessWidget {
  const NotAvailableView({super.key});

  @override
  Widget build(BuildContext context) => const MessageView(
    icon: Icons.block,
    title: 'Not available',
    message: 'This list was not found or you are not allowed to see it.',
  );
}
