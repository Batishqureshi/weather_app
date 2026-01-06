import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedProvider extends ChangeNotifier{

  bool _isSaved = false;
  bool get isSaved => _isSaved;
  List<String> _savedCities = [];
  List<String> get savedCities => _savedCities;


  Future<void> loadCities()async{
    final prefs = await SharedPreferences.getInstance();
    _savedCities = prefs.getStringList("saved_cities") ?? [];
    notifyListeners();
  }

  Future<void> addCity(String name,String icon) async {
    
    final entry = "$name|$icon";


    final prefs = await SharedPreferences.getInstance();

    if(_savedCities.contains(entry)) return;

    _savedCities.add(entry);
    prefs.setStringList("saved_cities", _savedCities);
    _isSaved = true;
    notifyListeners();


  }

  bool isCitySaved(String city,String icon){
    return _savedCities.contains("$city|$icon");
  }


}