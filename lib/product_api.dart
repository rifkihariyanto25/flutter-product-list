import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'product.dart';

/// A failure with a message that can be shown to the user.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;
}

class ProductApi {
  ProductApi({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        baseUrl = baseUrl ?? _defaultBaseUrl();

  final http.Client _client;
  final String baseUrl;

  static String _defaultBaseUrl() {
    const fromBuild = String.fromEnvironment('API_URL');
    if (fromBuild.isNotEmpty) return fromBuild;
    // The Android emulator reaches the host computer through 10.0.2.2.
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000';
    }
    return 'http://localhost:8000';
  }

  String imageUrl(String path) => '$baseUrl/storage/$path';

  Future<List<Product>> fetchProducts() async {
    final http.Response response;
    try {
      response = await _client.get(
        Uri.parse('$baseUrl/api/product'),
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw ApiException('Server di $baseUrl terlalu lama merespons.');
    } on Exception {
      throw ApiException('Tidak dapat terhubung ke $baseUrl.');
    }

    if (response.statusCode != 200) {
      throw ApiException('Server mengembalikan kode ${response.statusCode}.');
    }

    try {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      final items = (body as Map<String, dynamic>)['data'] as List<dynamic>;
      return items
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      throw const ApiException('Format data dari server tidak dikenali.');
    }
  }
}
