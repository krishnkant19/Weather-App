import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: Text("Weather App"),
      home: WeatherScreen(),
    );
  }
}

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

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController cityController = TextEditingController();
  final WeatherServices weatherServices = WeatherServices();

  Weather? weather;
  void getWeather() async {
    final result = await weatherServices.fetchWeather(cityController.text);

    setState(() {
      weather = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(title: const Text("Weather App")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: cityController,
                decoration: const InputDecoration(
                  hintText: "Enter city name",
                  hintStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                  ),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: getWeather,
                child: const Text("Get Weather"),
              ),
              const SizedBox(height: 20),

              if (weather != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${weather!.cityName}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${weather!.tempature} °C",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Weather: ${weather!.description}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
