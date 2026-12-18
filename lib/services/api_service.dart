import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../core/constants.dart';
import '../models/dessert.dart';

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Dessert>> fetchDesserts() async {
    try {
      final response = await _client
          .get(Uri.parse(AppConstants.dessertsUrl))
          .timeout(AppConstants.requestTimeout);

      if (response.statusCode != 200) {
        throw ApiException('Server error (${response.statusCode}). Please try again.');
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      final List<dynamic> list =
          decoded is List ? decoded : (decoded['desserts'] as List<dynamic>);

      return list
          .map((item) => Dessert.fromJson(item as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw const ApiException('No internet connection. Check your Wi-Fi and tap Retry.');
    } on http.ClientException {
      throw const ApiException('Could not reach the server. Check your connection.');
    } on TimeoutException {
      throw const ApiException('The server is taking too long to respond.');
    } on FormatException {
      throw const ApiException('The server sent invalid data.');
    } on TypeError {
      throw const ApiException('Unexpected data format from the server.');
    }
  }
}