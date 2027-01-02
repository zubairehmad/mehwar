import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../exceptions/backend_exception.dart';

export '../exceptions/backend_exception.dart';

class BackendRepository {
  String _baseUrl;
  BackendRepository._(this._baseUrl);

  static final _instance = BackendRepository._('');
  static String get baseUrl => _instance._baseUrl;

  static void updateBaseUrl(String newUrl) {
    _instance._baseUrl = newUrl;
  }

  /// Only purpose is to ensure that the backend is present and healthy.
  ///
  /// If health check suceeds (i.e the backend responds with status: ok), it returns without
  /// doing anything more.
  ///
  /// In case if health check fails, [BackendException] is thrown.
  static Future<void> checkHealth({
    Duration timeoutLimit = const Duration(seconds: 3),
  }) async {
    try {
      await http.get(Uri.parse('$baseUrl/api/v1/health')).timeout(timeoutLimit);
    } catch (e) {
      if (e is SocketException ||
          e is http.ClientException ||
          e is TimeoutException) {
        throw BackendException(
          msg: 'There is a network issue. Make sure the host ip and port are correctly given.',
          type: BackendErrorType.networkError,
        );
      }

      throw BackendException(
        msg: 'Unexpected backend error encountered. Please retry again.',
        type: BackendErrorType.unknownError,
      );
    }
  }
}
