import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ServiceHttpClient {
  final _client = http.Client();

  final String baseUrl = const String.fromEnvironment('API_BASE_URL').isNotEmpty
      ? const String.fromEnvironment('API_BASE_URL')
      : (!kIsWeb && defaultTargetPlatform == TargetPlatform.android
            ? 'http://10.0.2.2:8000'
            : 'http://localhost:8000');
  static const _headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };
  static const _timeout = Duration(seconds: 12);

  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse(baseUrl).resolve(endpoint);
    try {
      final response = await _client
          .get(url, headers: _headers)
          .timeout(_timeout);
      _logRequest('GET', url, response);
      return response;
    } catch (e) {
      throw Exception('Permintaan GET gagal: $e');
    }
  }

  Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse(baseUrl).resolve(endpoint);
    try {
      final response = await _client
          .post(url, headers: _headers, body: jsonEncode(body))
          .timeout(_timeout);
      _logRequest('POST', url, response, body);
      return response;
    } catch (e) {
      throw Exception('Permintaan POST gagal: $e');
    }
  }

  Future<http.Response> put(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse(baseUrl).resolve(endpoint);
    try {
      final response = await _client
          .put(url, headers: _headers, body: jsonEncode(body))
          .timeout(_timeout);
      _logRequest('PUT', url, response, body);
      return response;
    } catch (e) {
      throw Exception('Permintaan PUT gagal: $e');
    }
  }

  Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse(baseUrl).resolve(endpoint);
    try {
      final response = await _client
          .delete(url, headers: _headers)
          .timeout(_timeout);
      _logRequest('DELETE', url, response);
      return response;
    } catch (e) {
      throw Exception('Permintaan DELETE gagal: $e');
    }
  }

  void close() => _client.close();

  void _logRequest(
    String method,
    Uri url,
    http.Response response, [
    Map<String, dynamic>? body,
  ]) {
    if (!kDebugMode) return;
    log('$method $url (HTTP ${response.statusCode})', name: 'HTTP');
    if (body != null) log(jsonEncode(body), name: 'HTTP request');
    log(response.body, name: 'HTTP response');
  }
}
