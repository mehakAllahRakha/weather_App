// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:weather_app/model/weather%20model.dart';

// class WeatherService {
//   final String apiKey = "7c0c3cd5c146414fad532059250612";

//   Future<Weather> fetchWeather(String city) async {
//     final url =
//         "http://api.weatherapi.com/v1/current.json?key=$apiKey&q=$city&aqi=yes";
//     final response = await http.get(Uri.parse(url));

//     if (response.statusCode == 200) {
//       return Weather.fromJson(jsonDecode(response.body));
//     } else {
//       throw Exception("Failed to fetch weather");
//     }
//   }
// }
