enum BackendErrorType {
  networkError,
  internalError,
  unknownError,
}

class BackendException implements Exception {
  final String msg;
  final BackendErrorType type;
  BackendException({
    required this.msg,
    required this.type,
  });

  @override
  String toString() => "BackendExcpetion: $msg";
}
