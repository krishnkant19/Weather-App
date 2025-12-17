import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart'; // 👈 relative import

class WeatherServices {
  final String apiKey = "511950cf744ee6594b76ce03fb4d2a7f";

  Future<Weather> fetchWeather(String cityName) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }
}
