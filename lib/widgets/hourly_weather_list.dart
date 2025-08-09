import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/models/forecast_model.dart';

// ignore: must_be_immutable
class HourlyWeatherList extends StatelessWidget {
  double cardWidth, cardHeight;

  final List<HourlyWeather> hourlyList;

  HourlyWeatherList(this.cardWidth, this.cardHeight, this.hourlyList);
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: hourlyList.length,
        itemBuilder: (context, index) {
          final hourData = hourlyList[index];
          final time = DateTime.parse(hourData.time);
          return SizedBox(
            width: cardWidth * 0.2,
            child: Container(
              height: 100,
              child: Card(
                color: const Color.fromARGB(255, 55, 48, 144),
                // elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "${time.hour.toString().padLeft(2, '0')}:00",
                        style: GoogleFonts.dmSans(
                          fontSize: cardHeight * 0.05,
                          fontWeight: FontWeight.w200,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "${hourData.tempC.toStringAsFixed(1)}°C",
                        style: GoogleFonts.dmSans(
                          fontSize: cardHeight * 0.05,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Image.network(hourData.iconUrl, width: cardWidth * 0.1),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
