import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/date_format.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

// ignore: must_be_immutable
class WeatherCard extends StatelessWidget {
  final Weather weather;
  final List<ForecastDay> forecastDays;
  double screenWidth, screenHeight;
  WeatherCard(
    this.screenWidth,
    this.screenHeight,
    this.weather,
    this.forecastDays, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: screenHeight * 0.1),
          Text(
            formatDate(weather.date),
            style: GoogleFonts.dmSans(
              fontSize: screenWidth * 0.04,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: screenHeight * 0.015),
          Text(
            weather.city,
            style: GoogleFonts.poppins(
              fontSize: screenWidth * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: screenHeight * 0.025),

          // Various weather images
          Image.network(weather.iconUrl,width: screenWidth*0.5,height: screenWidth*0.5,fit: BoxFit.contain,),
          SizedBox(height: screenHeight * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${forecastDays[0].minTempC}°C",
                  style: GoogleFonts.dmSans(
                    fontSize: screenWidth * 0.05,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  '${weather.tempC}°C',
                  style: GoogleFonts.dmSans(
                    fontSize: screenWidth * 0.1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "${forecastDays[0].maxTempC}°C",
                  style: GoogleFonts.dmSans(
                    fontSize: screenWidth * 0.05,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
