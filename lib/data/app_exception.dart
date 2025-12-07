class AppException implements Exception {
  final _message;
  final _prefix;

  AppException([this._message, this._prefix]);

  @override
  String toString() {
    return '$_message$_prefix';
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message])
    : super(message, "Error During Communication: ");
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, "Invalid Request!");
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String? message])
    : super(message, "Unauthorized Request!");
}

class InvalidException extends AppException {
  InvalidException([String? message]) : super(message, "Invalid Input!");
}

class NoInternetException extends AppException {
  NoInternetException([String? message])
    : super(message, "No Internet Connection!");
}

/// Dilempar saat resource / endpoint tidak ditemukan (404).
class NotFoundException implements Exception {
  final String message;
  NotFoundException(this.message);

  @override
  String toString() => 'NotFoundException: $message';
}

/// Dilempar saat terjadi kesalahan internal server (500+).
class ServerErrorException implements Exception {
  final String message;
  ServerErrorException(this.message);

  @override
  String toString() => 'ServerErrorException: $message';
}
