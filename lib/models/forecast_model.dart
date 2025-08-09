class ForecastDay {
  final String date;
  final double maxTempC;
  final double minTempC;
  final List<HourlyWeather> hourly;

  ForecastDay({
    required this.date,
    required this.maxTempC,
    required this.minTempC,
    required this.hourly,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(
      date: json['date'],
      maxTempC: json['day']['maxtemp_c'],
      minTempC: json['day']['mintemp_c'],
      hourly: (json['hour'] as List)
          .map((hourJson) => HourlyWeather.fromJson(hourJson))
          .toList(),
    );
  }
}

class HourlyWeather {
  final String time;
  final double tempC;
  final String conditionText;
  final String iconUrl;

  HourlyWeather({
    required this.time,
    required this.tempC,
    required this.conditionText,
    required this.iconUrl,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) {
    return HourlyWeather(
      time: json['time'],
      tempC: json['temp_c'],
      conditionText: json['condition']['text'],
      iconUrl: 'https:${json['condition']['icon']}',
    );
  }
}
