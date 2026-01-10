import "dart:convert";

import "package:flutter/material.dart";
import 'package:http/http.dart' as http;
import "package:weather_app/models/forecast_model.dart";
import "package:weather_app/models/search_model.dart";
import "package:weather_app/models/weather_model.dart";

class ApiProvider with ChangeNotifier {
  String searchText = "";
  String _selectedCity = "Mumbai";

  Weather? _weatherData;
  ForecastModel? _forecastData;
  List<SearchLocation> _searchLocations = [];
  int? _responseLength;
  bool _isLoaded = false;
  bool _isFcDataLoaded = false;
  bool _isSearchDataLoaded = false;

  Weather? get weatherData => _weatherData;
  ForecastModel? get foreCastData => _forecastData;
  List<SearchLocation> get searchLocations => _searchLocations;
  int? get responseLength => _responseLength;
  bool get isLoaded => _isLoaded;
  bool get isFcDataLoaded => _isFcDataLoaded;
  bool get isSearchDataLoaded => _isSearchDataLoaded;
  String get selectedCity => _selectedCity;

  void changeCity(String city) async {
    _isLoaded = false;
    _isFcDataLoaded = false;
    notifyListeners();

    _selectedCity = city;
    await getData(city);
    await getForecastData(city);

    _isLoaded = true;
    _isFcDataLoaded = true;
    notifyListeners();
  }

  // Get Weather Data
  Future<void> getData(String city) async {

    final cityToLoad = city.trim().isNotEmpty ? city : "Mumbai";
    try {
      String url =
          "https://api.weatherapi.com/v1/current.json?key=53323a6f35be4840a2785438252601&q=$cityToLoad&aqi=no";
      final response = await http.get(Uri.parse(url));
      final sCode = response.statusCode;


      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _weatherData = Weather.fromJson(data);
        _isLoaded = true;
        notifyListeners();
        print("Weather Data loaded successfully!");
      } else {
        debugPrint("Error Loading Data!  Status code:  $sCode");
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  // Get Forecast Data
  Future<void> getForecastData(String city) async {
        final cityToLoad = city.trim().isNotEmpty ? city : "Mumbai";

    try {
      String url =
          "https://api.weatherapi.com/v1/forecast.json?key=53323a6f35be4840a2785438252601&q=$cityToLoad&days=3&aqi=no&alerts=no";
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('Response status: ${response.statusCode}');

        _forecastData = ForecastModel.fromJson(data);
        _isFcDataLoaded = true;

        notifyListeners();
        print("Forecast Data Loaded Successfully!");
      } else {
        debugPrint("Error Loading Data!");
      }
    } catch (e) {
      debugPrint("An Error: $e occured!");
    }
  }

  // Fetch the text typed by the user
  void updateText(String text) {
    searchText = text;
  }

  // Call getData() when clicked on search icon
  void performSearch() {
    if (searchText.trim().isEmpty) {
      getCityNames();
    } else {
      getCityNames(city: searchText);
    }
    print(searchText);
  }

  // Get City Names and store them in a dynamic list
  Future<void> getCityNames({String city = ""}) async {
    String url =
        "http://api.weatherapi.com/v1/search.json?key=53323a6f35be4840a2785438252601&q=$city";

    final response = await http.get(Uri.parse(url));


    try {
      if (response.statusCode == 200) {

        List<dynamic> data = jsonDecode(response.body);
        _searchLocations = data.map((e) => SearchLocation.fromJson(e)).toList();
        _responseLength = data.length;

        _isSearchDataLoaded = true;
        notifyListeners();
      } else {
        debugPrint("Error Loading Data!");
      }
    } catch (e) {
      debugPrint("An Error: $e occured!");
    }
  }
}
