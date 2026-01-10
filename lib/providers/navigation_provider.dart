import 'package:flutter/material.dart';
import 'package:weather_app/pages/home_page.dart';
import 'package:weather_app/pages/save_page.dart';
import 'package:weather_app/pages/search_page.dart';

class NavigationProvider with ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  final pages = [const HomePage(), const SearchPage(), const SavePage()];

  navigateBottomBar(value) {
    _selectedIndex = value;
    notifyListeners();
  }


  void setSelectedIndex(int index){
    _selectedIndex = index;
    notifyListeners();
  }
}
