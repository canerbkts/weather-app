import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/widgets/forecast_info.dart';
import 'package:weather_app/widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Weather _weather;
  late List<ForecastDay> _forecastDays;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _getWeather('Istanbul');
  }

  Future<void> _getWeather(String city) async {
    setState(() => isLoading = true);
    try {
      final weatherData = await WeatherService().fetchFullWeather(
        city,
        days: 2,
      );
      setState(() {
        _weather = weatherData.currentWeather;
        _forecastDays = weatherData.forecastDays;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Veri alınamadı: $e")));
    }
  }

  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        children: [
          WeatherCard(screenWidth, screenHeight, _weather, _forecastDays),
          SizedBox(height: screenHeight * 0.05),
          Expanded(
            child: ForecastInfo(screenWidth, screenHeight, _forecastDays),
          ),
        ],
      ),
    );
  }
}
