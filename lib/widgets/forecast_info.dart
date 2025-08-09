import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/widgets/daily_weather_list.dart';
// import 'package:weather_app/widgets/daily_weather_list.dart';
// import 'package:weather_app/models/weather_response.dart';
import 'package:weather_app/widgets/hourly_weather_list.dart';

// ignore: must_be_immutable
class ForecastInfo extends StatelessWidget {
  double screenWidth, screenHeight;
  late double containerWidth, containerHeight;

  List<ForecastDay> forecastDays;
  ForecastInfo(
    this.screenWidth,
    this.screenHeight,
    this.forecastDays, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    containerWidth = screenWidth;
    containerHeight = screenHeight * 0.3;
    return Container(
      padding: EdgeInsets.only(left: 10),
      width: containerWidth,
      height: containerHeight,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 97, 97, 97),
            blurRadius: 20.0,
            spreadRadius: 2.0,
            offset: Offset(-2.0, 0), // shadow direction: bottom right
          ),
        ],
        color: const Color.fromARGB(255, 43, 40, 109),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          topRight: Radius.circular(35),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: containerWidth * 0.5,
            height: containerHeight * 0.15,
          ),

          //HOURLY FORECAST INFO
          Container(
            width: containerWidth * 0.95,
            height: containerHeight * 0.1,
            child: Text(
              "Today",
              style: GoogleFonts.dmSans(
                fontSize: containerHeight * 0.07,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),
          ),

          HourlyWeatherList(
            containerWidth,
            containerHeight,
            forecastDays[0].hourly,
          ),
          Divider(
            endIndent: 20,
            indent: 10,
            color: Color.fromARGB(255, 55, 48, 144),
          ),

          //DAILY FORECAST INFO
          Container(
            margin: EdgeInsets.only(top: 10),
            width: containerWidth * 0.95,
            // height: containerHeight * 0.1,
            // color: color,
            child: Text(
              textAlign: TextAlign.left,
              "Every day",
              style: GoogleFonts.dmSans(
                fontSize: containerHeight * 0.07,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),
          ),
          DailyWeatherList(screenWidth, forecastDays),
        ],
      ),
    );
  }
}
