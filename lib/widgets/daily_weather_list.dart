import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/date_format.dart';
import 'package:weather_app/models/forecast_model.dart';

// ignore: must_be_immutable
class DailyWeatherList extends StatelessWidget {
  double screenWidth;
  final List<ForecastDay> dayList;
  DailyWeatherList(this.screenWidth, this.dayList, {super.key});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.vertical,
        itemCount: dayList.length,
        itemBuilder: (context, index) {
          final dayData = dayList[index];
          final date = formatDate(dayData.date);
          return SizedBox(
            width: screenWidth * 0.2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(top: 20, left: 5),
                  child: Text(
                    date,
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w200,
                      color: Colors.white,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 20, right: 15),
                      child: Text(
                        '${dayData.maxTempC.toString()}°',
                        style: GoogleFonts.dmSans(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 20, right: 15),
                      child: Text(
                        '${dayData.minTempC.toString()}°',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w200,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 20, right: 8),
                      child: Image.asset(
                        'assets/images/sun.png',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
