import 'dart:convert';

class Weather {
  final Location location;
  final Current current;

  Weather({required this.location, required this.current});

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      location: Location.fromJson(json['location']),
      current: Current.fromJson(json['current']),
    );
  }
}

class Location {
  final String name;
  final String region;
  final String country;
  final double lat;
  final double lon;
  final String timezone;
  final String localtime;

  Location({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.timezone,
    required this.localtime,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      name: json['name'],
      region: json['region'],
      country: json['country'],
      lat: json['lat'].toDouble(),
      lon: json['lon'].toDouble(),
      timezone: json['tz_id'],
      localtime: json['localtime'],
    );
  }
}

class Current {
  final double tempC;
  final double tempF;
  final bool isDay;
  final Condition condition;
  final double windKph;
  final int humidity;
  final double feelsLikeC;
  final double visibilityKm;
  final double uvIndex;

  Current({
    required this.tempC,
    required this.tempF,
    required this.isDay,
    required this.condition,
    required this.windKph,
    required this.humidity,
    required this.feelsLikeC,
    required this.visibilityKm,
    required this.uvIndex,
  });

  factory Current.fromJson(Map<String, dynamic> json) {
    return Current(
      tempC: json['temp_c'].toDouble(),
      tempF: json['temp_f'].toDouble(),
      isDay: json['is_day'] == 1,
      condition: Condition.fromJson(json['condition']),
      windKph: json['wind_kph'].toDouble(),
      humidity: json['humidity'],
      feelsLikeC: json['feelslike_c'].toDouble(),
      visibilityKm: json['vis_km'].toDouble(),
      uvIndex: json['uv'].toDouble(),
    );
  }
}

class Condition {
  final String text;
  final String icon;

  Condition({required this.text, required this.icon});

  factory Condition.fromJson(Map<String, dynamic> json) {
    return Condition(
      text: json['text'],
      icon: "https:${json['icon']}", // Adding "https:" to avoid issues
    );
  }
}
