import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _loading = false;
  String? _error;

  List<Weather> _weathers = [];

  final String apiKey = "7c0c3cd5c146414fad532059250612";

  final List<String> defaultCities = [
    "Karachi",
    "Islamabad",
    "Lahore",
    "Peshawar",
    "Quetta",
    "KPK",
    "London",
    "New York",
    "Los Angeles",
    "Chicago",
    "Dubai",
    "Tokyo",
    "Delhi",
    "Shanghai",
    "Beijing",
    "Paris",
    "France",
    "Berlin",
    "Germany",
    "Sydney",
    "Melbourne",
    "Australia",
    "Palestine",
    "Seoul",
    "Korea",
    "California",
    "China",
    "Moscow",
    "Russia",
    "São Paulo",
    "Rio de Janeiro",
    "Brazil",
    "Cairo",
    "Egypt",
    "Bangkok",
    "Thailand",
    "Istanbul",
    "Turkey",
    "Rome",
    "Italy",
    "Barcelona",
    "Spain",
  ];

  @override
  void initState() {
    super.initState();
    for (var city in defaultCities) {
      _fetch(city);
    }
  }

  Future<void> _fetch(String city) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final url =
          'http://api.weatherapi.com/v1/current.json?key=$apiKey&q=${Uri.encodeComponent(city)}&aqi=yes';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final w = Weather.fromJson(json);
        w.city = city;

        setState(() {
          _weathers.removeWhere((element) => element.city == city);
          _weathers.add(w);
        });
      } else {
        setState(() {
          _error = "City not found: $city";
        });
      }
    } catch (e) {
      setState(() {
        _error = "Error fetching weather for $city";
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _refresh() async {
    for (var city in _weathers.map((e) => e.city)) {
      await _fetch(city);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Search bar
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'Search a city',
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: () {
                              final city = _controller.text.trim();
                              if (city.isNotEmpty) _fetch(city);
                            },
                          ),
                        ),
                        onSubmitted: (_) {
                          final city = _controller.text.trim();
                          if (city.isNotEmpty) _fetch(city);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Loading or error
                if (_loading) const CircularProgressIndicator(),
                if (_error != null)
                  Text(
                    _error!,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                  ),

                const SizedBox(height: 10),

                // Weather list
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    child: ListView.builder(
                      itemCount: _weathers.length,
                      itemBuilder: (context, index) {
                        final w = _weathers[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 4,
                          ),
                          color: Colors.white.withOpacity(0.9),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        w.city,
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Image.network(
                                      'https:${w.icon}',
                                      width: 60,
                                      height: 60,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Condition: ${w.conditionText}',
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Feels like: ${w.feelslikeC} °C',
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Humidity: ${w.humidity}%',
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Wind: ${w.windKph} kph, Cloud: ${w.cloud}%',
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Last Updated: ${w.lastUpdated}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Weather {
  String city = "";
  double feelslikeC;
  String conditionText;
  int humidity;
  double windKph;
  int cloud;
  String icon;
  String lastUpdated;

  Weather({
    required this.feelslikeC,
    required this.conditionText,
    required this.humidity,
    required this.windKph,
    required this.cloud,
    required this.icon,
    required this.lastUpdated,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    return Weather(
      feelslikeC: current['feelslike_c'].toDouble(),
      conditionText: current['condition']['text'],
      humidity: current['humidity'],
      windKph: current['wind_kph'].toDouble(),
      cloud: current['cloud'],
      icon: current['condition']['icon'],
      lastUpdated: current['last_updated'],
    );
  }
}
