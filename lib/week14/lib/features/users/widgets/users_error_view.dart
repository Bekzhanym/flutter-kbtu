import 'package:flutter/material.dart';
import 'package:week14/core/errors/api_exception.dart';
import 'package:week14/core/widgets/generic_error_view.dart';
import 'package:week14/core/widgets/not_available_view.dart';
import 'package:week14/core/widgets/offline_view.dart';
import 'package:week14/core/widgets/server_error_view.dart';

class UsersErrorView extends StatelessWidget {
  const UsersErrorView(this.error, {super.key, required this.onRetry});

  final ApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return switch (error) {
      NoConnectionException() => OfflineView(onRetry: onRetry),
      NotFoundException() ||
      UnauthorizedException() => const NotAvailableView(),
      ServerException(:final status) => ServerErrorView(
        status,
        onRetry: onRetry,
      ),
      BadResponseException() => const GenericErrorView(),
    };
  }
}
