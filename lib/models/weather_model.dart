class Weather {
  final String city;
  final double tempC;
  final String condition;
  final String iconUrl;

  final String date;

  Weather({
    required this.city,
    required this.tempC,
    required this.condition,
    required this.iconUrl,
    required this.date,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['location']['name'],
      tempC: json['current']['temp_c'].toDouble(),
      condition: json['current']['condition']['text'],
      iconUrl: "https:${json['current']['condition']['icon']}",
      date: json['location']['localtime'],
    );
  }
}
