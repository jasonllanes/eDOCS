import 'dart:io';
import 'package:http/http.dart' as http;
import '../services/token_storage.dart';

class AuthInterceptor {
  // Add authentication headers to HTTP requests
  static Future<Map<String, String>> getAuthHeaders() async {
    final token = await TokenStorage.getToken();

    Map<String, String> headers = {'Content-Type': 'application/json'};

    if (token != null) {
      headers['Authorization'] = 'Token $token';
    }

    return headers;
  }

  // Custom HTTP client with authentication
  static Future<http.Client> getClient() async {
    return _AuthenticatedClient(await getAuthHeaders());
  }
}

// Custom HTTP client that adds authentication headers to all requests
class _AuthenticatedClient extends http.BaseClient {
  final Map<String, String> headers;
  final http.Client _inner = http.Client();

  _AuthenticatedClient(this.headers);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    headers.forEach((key, value) {
      request.headers[key] = value;
    });

    return _inner.send(request);
  }

  @override
  void close() {
    _inner.close();
  }
}
