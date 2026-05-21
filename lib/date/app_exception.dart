class AppException implements Exception {
  final String _message;
  final String _prefix;

  AppException(this._message, this._prefix);

  @override
  String toString() {
    return '$_prefix$_message';
  }
}

class InternetException extends AppException {
  InternetException([String? message])
      : super(
          message ?? 'No Internet Connection',
          'InternetException: ',
        );

  @override
  String toString() {
    return '$_prefix$_message';
  }
}

class RequestTimeOutException extends AppException {
  RequestTimeOutException([String? message])
      : super(
          message ?? 'RequestTimeOur',
          'RequestException',
        );

  @override
  String toString() {
    return '$_prefix $_message';
  }
}

class ServerException extends AppException {
  ServerException([String? message])
      : super(
          message ?? 'Internal Server Error',
          'ServerException',
        );

  @override
  String toString() {
    return '$_prefix $_message';
  }
}

class ErrorException extends AppException {
  ErrorException([String? message])
      : super(
          message ?? 'Error',
          'ErrorException',
        );

  @override
  String toString() {
    return '$_prefix $_message';
  }
}

class InvalidUrlException extends AppException {
  InvalidUrlException([String? message])
      : super(
          message ?? 'InvalidUrl',
          'InvalidUrlException',
        );

  @override
  String toString() {
    return '$_prefix $_message';
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message])
      : super(
          message ?? 'FetchData',
          'FetchDataException',
        );

  @override
  String toString() {
    return '$_prefix $_message';
  }
}
