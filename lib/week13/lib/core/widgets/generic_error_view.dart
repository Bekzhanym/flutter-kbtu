import 'package:flutter/material.dart';
import 'package:week13/core/widgets/message_view.dart';

class GenericErrorView extends StatelessWidget {
  const GenericErrorView({super.key});

  @override
  Widget build(BuildContext context) => const MessageView(
    icon: Icons.bug_report_outlined,
    title: 'Something went wrong',
    message: 'The server answered with data we could not read.',
  );
}
