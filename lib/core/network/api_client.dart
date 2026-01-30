import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../errors/exceptions.dart';

/// HTTP client for API communication with GO backend
/// Note: Consider using 'dio' package for production apps
class ApiClient {
  final http.Client _client;
  String? _accessToken;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  /// Set authentication token
  void setToken(String token) {
    _accessToken = token;
  }

  /// Clear authentication token
  void clearToken() {
    _accessToken = null;
  }

  /// GET request
  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final response = await _client.get(
        uri,
        headers: _buildHeaders(),
      ).timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// POST request
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final response = await _client.post(
        uri,
        headers: _buildHeaders(),
        body: body != null ? jsonEncode(body) : null,
      ).timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// PUT request
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final response = await _client.put(
        uri,
        headers: _buildHeaders(),
        body: body != null ? jsonEncode(body) : null,
      ).timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// DELETE request
  Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
      final response = await _client.delete(
        uri,
        headers: _buildHeaders(),
      ).timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Build request headers
  Map<String, String> _buildHeaders() {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (_accessToken != null) {
      headers['Authorization'] = 'Bearer $_accessToken';
    }

    return headers;
  }

  /// Handle HTTP response
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) {
        return {'success': true};
      }
      return jsonDecode(response.body);
    }

    // Handle error responses
    final errorBody = response.body.isNotEmpty
        ? jsonDecode(response.body)
        : {'message': 'Unknown error'};

    switch (response.statusCode) {
      case 401:
        throw AuthenticationException(
          errorBody['message'] ?? 'Unauthorized',
          response.statusCode.toString(),
        );
      case 403:
        throw AuthenticationException(
          errorBody['message'] ?? 'Forbidden',
          response.statusCode.toString(),
        );
      case 404:
        throw ServerException(
          errorBody['message'] ?? 'Not found',
          '404',
        );
      case 500:
      case 502:
      case 503:
        throw ServerException(
          errorBody['message'] ?? 'Server error',
          response.statusCode.toString(),
        );
      default:
        throw ServerException(
          errorBody['message'] ?? 'Request failed',
          response.statusCode.toString(),
        );
    }
  }

  /// Handle errors
  Exception _handleError(dynamic error) {
    if (error is AppException) {
      return error;
    }
    if (error.toString().contains('SocketException')) {
      return NetworkException();
    }
    return ServerException('Unexpected error: ${error.toString()}');
  }

  /// Dispose client
  void dispose() {
    _client.close();
  }
}
