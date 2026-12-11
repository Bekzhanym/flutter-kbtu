import 'package:kbtu_canteen/core/api/api_exception.dart';

extension ApiExceptionMessage on ApiException {
  String get message => switch (this) {
    NoConnectionException() => 'No connection. Check the network.',
    UnauthorizedException() => 'Your session has ended. Sign in again.',
    NotFoundException() => 'It is gone. Go back and pick another one.',
    ClientErrorException(:final status) => 'The request was refused ($status).',
    ServerException(:final status) => 'Server error ($status). Try again.',
    BadResponseException() => 'The server sent data we could not read.',
  };
}
