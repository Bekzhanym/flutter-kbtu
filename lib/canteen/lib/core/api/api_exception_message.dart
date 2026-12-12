import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';

extension ApiExceptionMessage on ApiException {
  String message(AppLocalizations l10n) => switch (this) {
    NoConnectionException() => l10n.errorNoConnection,
    UnauthorizedException() => l10n.errorUnauthorized,
    NotFoundException() => l10n.errorNotFound,
    ClientErrorException(:final status) => l10n.errorClient(status),
    ServerException(:final status) => l10n.errorServer(status),
    BadResponseException() => l10n.errorBadResponse,
  };
}
