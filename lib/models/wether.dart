class Weather {
  final String cityName;
  final double tempature;
  final String description;
  final int huminty;
  final double windspeed;
  final int sunrise;
  final int sunset;

  Weather({
    required this.cityName,
    required this.tempature,
    required this.description,
    required this.huminty,
    required this.windspeed,
    required this.sunrise,
    required this.sunset,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      tempature: json['main']['temp'].toDouble(),
      description: json['weather'][0]['description'],
      huminty: json['main']['humidity'],
      windspeed: json['wind']['speed'].toDouble(), // ✅ FIX HERE
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset'],
    );
  }
}
