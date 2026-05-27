import 'dart:convert';
import 'package:http/http.dart' as http;
import 'storage_service.dart';

class HttpClient {
  // Singleton — una sola instancia en toda la app
  static final HttpClient _instance = HttpClient._internal();
  factory HttpClient() => _instance;
  HttpClient._internal();

  final http.Client _client = http.Client();

  // Headers públicos para requests sin token (login, register)
  Map<String, String> get _publicHeaders => {
        'Content-Type': 'application/json',
      };

  // Headers privados con token para requests protegidos
  Future<Map<String, String>> get _authHeaders async {
    final token = await StorageService.getToken();
    return {
      'Content-Type':  'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // ── Métodos públicos (sin token) ──────────────────

  Future<http.Response> publicPost(
    String url,
    Map<String, dynamic> body,
  ) async {
    return _client.post(
      Uri.parse(url),
      headers: _publicHeaders,
      body: jsonEncode(body),
    );
  }

  // ── Métodos privados (con token) ──────────────────

  Future<http.Response> get(String url) async {
    return _client.get(
      Uri.parse(url),
      headers: await _authHeaders,
    );
  }

  Future<http.Response> post(
    String url,
    Map<String, dynamic> body,
  ) async {
    return _client.post(
      Uri.parse(url),
      headers: await _authHeaders,
      body: jsonEncode(body),
    );
  }

  Future<http.Response> put(
    String url,
    Map<String, dynamic> body,
  ) async {
    return _client.put(
      Uri.parse(url),
      headers: await _authHeaders,
      body: jsonEncode(body),
    );
  }

  Future<http.Response> delete(String url) async {
    return _client.delete(
      Uri.parse(url),
      headers: await _authHeaders,
    );
  }
}