import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/api/api_exception_message.dart';
import 'package:kbtu_canteen/core/widgets/message_view.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final ApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final (icon, title) = switch (error) {
      NoConnectionException() => (Icons.wifi_off, 'No connection'),
      UnauthorizedException() => (Icons.lock_outline, 'Not signed in'),
      NotFoundException() => (Icons.search_off, 'Not found'),
      ClientErrorException(:final status) => (
        Icons.block,
        'Request refused ($status)',
      ),
      ServerException(:final status) => (
        Icons.dns_outlined,
        'Server error ($status)',
      ),
      BadResponseException() => (
        Icons.bug_report_outlined,
        'Unreadable answer',
      ),
    };
    final gone = error is NotFoundException;
    return MessageView(
      icon: icon,
      title: title,
      message: error.message,
      actionLabel: gone ? 'Go back' : 'Retry',
      actionIcon: gone ? Icons.arrow_back : Icons.refresh,
      onAction: gone ? () => Navigator.of(context).maybePop() : onRetry,
      isError: true,
    );
  }
}
