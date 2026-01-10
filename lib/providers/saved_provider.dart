
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedProvider extends ChangeNotifier{

  List<String> _savedCities = [];
  List<String> get savedCities => _savedCities;


  Future<void> loadCities()async{
    final prefs = await SharedPreferences.getInstance();
    _savedCities = prefs.getStringList("saved_cities") ?? [];
    notifyListeners();
  }

  Future<void> addCity(String name,String icon, String region) async {
    
    final entry = "$name|$icon|$region";


    final prefs = await SharedPreferences.getInstance();

    if(_savedCities.contains(entry)) return;

    _savedCities.add(entry);
    await prefs.setStringList("saved_cities", _savedCities);
    notifyListeners();


  }

  bool isCitySaved(String city){
    return _savedCities.any((e) => e.startsWith("$city|"));
  }

  Future<void> removeCity(String name) async {
    


    final prefs = await SharedPreferences.getInstance();


    _savedCities.removeWhere((e) => e.startsWith("$name|"));

    await prefs.setStringList("saved_cities", _savedCities);
    notifyListeners();


  }

  // Clear all saved cities
  Future<void> clearAllCities() async {

    final prefs = await SharedPreferences.getInstance();
    _savedCities.clear();
    await prefs.remove("saved_cities");
    notifyListeners();

  }

 
}