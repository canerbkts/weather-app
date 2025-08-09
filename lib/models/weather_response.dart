import 'weather_model.dart';
import 'forecast_model.dart';

class WeatherResponse {
  final Weather currentWeather;
  final List<ForecastDay> forecastDays;

  WeatherResponse({required this.currentWeather, required this.forecastDays});

  factory WeatherResponse.fromJson(Map<String, dynamic> json) {
    return WeatherResponse(
      currentWeather: Weather.fromJson(json),
      forecastDays: (json['forecast']['forecastday'] as List)
          .map((e) => ForecastDay.fromJson(e))
          .toList(),
    );
  }
}
