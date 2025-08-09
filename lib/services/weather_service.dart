import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_response.dart';

class WeatherService {
  final String apiKey = 'YOUR API KEY';
  final String baseUrl = 'https://api.weatherapi.com/v1';

  Future<WeatherResponse> fetchFullWeather(
    String cityName, {
    int days = 3,
  }) async {
    final url = Uri.parse(
      '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=$days',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      return WeatherResponse.fromJson(jsonBody);
    } else {
      throw Exception('Hava durumu alınamadı: ${response.statusCode}');
    }
  }
}
