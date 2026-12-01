import 'dart:async' show TimeoutException;
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/error/exceptions.dart';
import '../models/feed_model.dart';
import '../models/gym_details_model.dart';

/// Singurul loc din aplicație care "vorbește" HTTP cu serverul.
class FitnessRemoteDataSource {
  FitnessRemoteDataSource({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  static const String _baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v3';

  /// Serverul gratuit (Render) "adoarme"; prima cerere poate dura mult.
  static const Duration _timeout = Duration(seconds: 45);

  Future<FeedModel> getFeed() async {
    final json = await _getJson('/feed');
    return FeedModel.fromJson(json);
  }

  Future<GymDetailsModel> getGymDetails() async {
    final json = await _getJson('/feed/details');
    return GymDetailsModel.fromJson(json);
  }

  /// GET + verificare status + decodare JSON.
  Future<Map<String, dynamic>> _getJson(String path) async {
    try {
      final response = await _client
          .get(
            Uri.parse('$_baseUrl$path'),
            headers: {'Accept': 'application/json'},
          )
          .timeout(_timeout);

      if (response.statusCode != 200) {
        throw ServerException(response.statusCode);
      }

      // bodyBytes + utf8: păstrează corect caracterele speciale (ex. "&").
      return jsonDecode(utf8.decode(response.bodyBytes))
          as Map<String, dynamic>;
    } on TimeoutException {
      throw const NetworkException('Request timed out');
    } on http.ClientException catch (e) {
      throw NetworkException(e.message);
    }
  }
}
