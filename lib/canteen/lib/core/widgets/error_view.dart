import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/api/api_exception_message.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/widgets/message_view.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final ApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (icon, title) = switch (error) {
      NoConnectionException() => (Icons.wifi_off, l10n.errorNoConnectionTitle),
      UnauthorizedException() => (
        Icons.lock_outline,
        l10n.errorUnauthorizedTitle,
      ),
      NotFoundException() => (Icons.search_off, l10n.errorNotFoundTitle),
      ClientErrorException(:final status) => (
        Icons.block,
        l10n.errorClientTitle(status),
      ),
      ServerException(:final status) => (
        Icons.dns_outlined,
        l10n.errorServerTitle(status),
      ),
      BadResponseException() => (
        Icons.bug_report_outlined,
        l10n.errorBadResponseTitle,
      ),
    };
    final gone = error is NotFoundException;
    return MessageView(
      icon: icon,
      title: title,
      message: error.message(l10n),
      actionLabel: gone ? l10n.goBack : l10n.retry,
      actionIcon: gone ? Icons.arrow_back : Icons.refresh,
      onAction: gone ? () => Navigator.of(context).maybePop() : onRetry,
      isError: true,
    );
  }
}
