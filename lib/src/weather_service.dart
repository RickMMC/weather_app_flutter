import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  static const _baseUrl = 'api.openweathermap.org';
  final String apiKey = dotenv.env['API_KEY'] ?? '';

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final sanitizedCity =
        city.trim().replaceAll(RegExp(r'[^a-zA-ZÀ-ÿ\s,]'), '');

    if (sanitizedCity.isEmpty) {
      throw Exception('Ciudad inválida');
    }

    final uri = Uri.https(_baseUrl, '/data/2.5/weather',
        {'q': '$sanitizedCity,MX', 'appid': apiKey, 'units': 'metric'});

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 404) {
        throw Exception('Ciudad no encontrada');
      } else if (response.statusCode == 429) {
        throw Exception('Demasiadas peticiones, intenta más tarde');
      } else {
        throw Exception('Error del servidor (${response.statusCode})');
      }
    } on http.ClientException {
      throw Exception('Error de conexión');
    } on Exception catch (e) {
      throw Exception('Error: $e');
    }
  }
}
