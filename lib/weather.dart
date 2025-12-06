import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherScreen extends StatefulWidget {
  final String apiUrl;
  const WeatherScreen({super.key, required this.apiUrl});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _loading = false;
  String? _error;
  Weather? _weather;

  @override
  void initState() {
    super.initState();
    _controller.text = "Karachi";
    _fetchWeather("Karachi"); // Default city
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: const Text('Weather', style: TextStyle(fontSize: 30)),
        backgroundColor: Colors.deepPurple[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Type a city name (e.g. Karachi or London)',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Enter city name',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _validateAndFetch(), // Enter key
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _validateAndFetch,
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: SingleChildScrollView(child: _buildResult()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _validateAndFetch() {
    final input = _controller.text.trim();
    if (input.isEmpty) {
      setState(() {
        _error = "Please enter a city name";
        _weather = null;
      });
      return;
    }
    _fetchWeather(input); // Exact city fetch
  }

  void _fetchWeather(String city) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final url = widget.apiUrl.replaceAll('CITY', Uri.encodeComponent(city));
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        setState(() {
          _weather = Weather.fromJson(json);
        });
      } else {
        setState(() {
          _error = 'City not found';
          _weather = null;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error fetching weather';
        _weather = null;
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Widget _buildResult() {
    if (_loading) return const CircularProgressIndicator();
    if (_error != null)
      return Text(_error!, style: const TextStyle(color: Colors.red));
    if (_weather == null) return const Text('Search a city to show weather');

    final w = _weather!;
    return Column(
      children: [
        const SizedBox(height: 6),
        Text(
          'Feels like: ${w.feelslikeC} °C',
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 6),
        Text(
          'Condition: ${w.conditionText}',
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 6),
        Text('Humidity: ${w.humidity}%', style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}

class Weather {
  double feelslikeC;
  String conditionText;
  int humidity;

  Weather({
    required this.feelslikeC,
    required this.conditionText,
    required this.humidity,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    return Weather(
      feelslikeC: current['feelslike_c'].toDouble(),
      conditionText: current['condition']['text'],
      humidity: current['humidity'],
    );
  }
}
