

// class Weather {
// final String locationName;
// final String localTime;
// final double tempC;
// final double tempF;
// final String conditionText;
// final String iconUrl;
// final int humidity;
// final double feelslikeC;


// Weather({
// required this.locationName,
// required this.localTime,
// required this.tempC,
// required this.tempF,
// required this.conditionText,
// required this.iconUrl,
// required this.humidity,
// required this.feelslikeC,
// });


// factory Weather.fromJson(Map<String, dynamic> json) {
// final location = json['location'] ?? {};
// final current = json['current'] ?? {};
// final condition = current['condition'] ?? {};


// String icon = condition['icon'] ?? '';
// // API returns icons often starting with "//" so make it a valid URL
// if (icon.startsWith('//')) icon = 'https:' + icon;


// return Weather(
// locationName: location['name'] ?? 'Unknown',
// localTime: location['localtime'] ?? '',
// tempC: (current['temp_c'] ?? 0).toDouble(),
// tempF: (current['temp_f'] ?? 0).toDouble(),
// conditionText: condition['text'] ?? '',
// iconUrl: icon,
// humidity: (current['humidity'] ?? 0).toInt(),
// feelslikeC: (current['feelslike_c'] ?? 0).toDouble(),
// );
// }
// }