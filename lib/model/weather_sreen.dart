// import 'package:flutter/material.dart';
// import 'package:weather_app/service/weatherService.dart';

// class WeatherScreen extends StatefulWidget {
//   const WeatherScreen({super.key});

//   @override
//   State<WeatherScreen> createState() => _WeatherScreenState();
// }

// class _WeatherScreenState extends State<WeatherScreen> {
//   final TextEditingController _controller = TextEditingController();
//   bool _loading = false;
//   String? _error;
//   Weather? _weather;

//   @override
//   void initState() {
//     super.initState();
//     _controller.text = "Karachi";
//     _fetch("Karachi"); // default city load
//   }

//   // Removed duplicate build method to resolve the error.

//   // ✅ Yahan paste karo:
//   void _fetch([String? city]) async {
//     setState(() {
//       _loading = true;
//       _error = null;
//     });

//     try {
//       final service = WeatherService();
//       final data = await service.fetchWeather(city ?? _controller.text.trim());

//       setState(() {
//         _weather = data;
//       });
//     } catch (e) {
//       setState(() {
//         _error = "City not found";
//       });
//     } finally {
//       setState(() {
//         _loading = false;
//       });
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Simple Weather App')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text(
//               'Type a city name (e.g. Karachi or London)',
//               style: TextStyle(fontSize: 14),
//             ),
//             const SizedBox(height: 8),

//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: const InputDecoration(
//                       hintText: 'Enter city name',
//                       border: OutlineInputBorder(),
//                     ),
//                     onSubmitted: (_) => _fetch(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 ElevatedButton(onPressed: _fetch, child: const Text('Search')),
//               ],
//             ),

//             const SizedBox(height: 20),

//             Expanded(
//               child: Center(
//                 child: SingleChildScrollView(child: _buildResult()),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildResult() {
//     if (_loading) {
//       return const CircularProgressIndicator();
//     }
//     if (_error != null) {
//       return Text("Error: $_error");
//     }
//     if (_weather == null) {
//       return const Text("Search a city to show weather");
//     }

//     final w = _weather!;
//     return Column(
//       children: [
//         const SizedBox(height: 6),
//         Text('Feels like: ${w.feelslikeC} °C'),
//         const SizedBox(height: 6),
//         Text('Condition: ${w.conditionText}'),
//         const SizedBox(height: 6),
//         Text('Humidity: ${w.humidity}%'),
//       ],
//     );
//   }

//   void _fetch() {
//     // Tum apni API call yahan likh rahe ho.
//   }
// }

//   // Removed duplicate _fetch method to avoid confusion.
