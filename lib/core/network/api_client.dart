import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int statusCode;
  final String message;
  const ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException ($statusCode): $message';
}

class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);

  @override
  String toString() => 'NetworkException: $message';
}

class ApiClient {
  final String baseUrl;
  final Duration timeoutDuration;

  ApiClient({
    this.baseUrl = 'https://api.mittikhata.mp.gov.in/v1',
    this.timeoutDuration = const Duration(seconds: 10),
  });

  Future<Map<String, String>> _getHeaders() async {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer SIMULATED_GOVT_JWT_TOKEN_12345',
    };
  }

  Future<dynamic> get(String path) async {
    final url = Uri.parse('$baseUrl$path');
    final headers = await _getHeaders();

    print('[API GET] Requesting: $url');
    try {
      final response = await http.get(url, headers: headers).timeout(timeoutDuration);
      return _processResponse(response);
    } on TimeoutException {
      throw const NetworkException('Connection timed out. Please try again.');
    } on Exception catch (e) {
      throw NetworkException('Network error occurred: $e');
    }
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl$path');
    final headers = await _getHeaders();

    print('[API POST] Requesting: $url with body: $body');
    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(body),
      ).timeout(timeoutDuration);
      return _processResponse(response);
    } on TimeoutException {
      throw const NetworkException('Connection timed out. Please try again.');
    } on Exception catch (e) {
      throw NetworkException('Network error occurred: $e');
    }
  }

  dynamic _processResponse(http.Response response) {
    final code = response.statusCode;
    print('[API RESPONSE] Status: $code, Body Length: ${response.body.length}');

    if (code >= 200 && code < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }

    switch (code) {
      case 401:
        throw const ApiException(401, 'Session expired. Please log in again.');
      case 403:
        throw const ApiException(403, 'Access denied. You do not have permissions.');
      case 404:
        throw const ApiException(404, 'Resource not found on government servers.');
      case 429:
        throw const ApiException(429, 'Too many requests. Please try again later.');
      case 500:
      default:
        throw ApiException(code, 'Internal government server error status $code.');
    }
  }
}
