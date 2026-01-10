import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/providers/navigation_provider.dart';
import 'package:weather_app/providers/theme_provider.dart';

class BottomNavbar extends StatelessWidget {
  const BottomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NavigationProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.isDarkMode;
    final pages = provider.pages;
    final selectedIndex = provider.selectedIndex;

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
          backgroundColor: isDarkMode
              ? const Color.fromARGB(255, 33, 33, 33)
              : const Color(0xFFFFFFFF),
          color: isDarkMode
              ? const Color.fromARGB(255, 29, 27, 32)
              : const Color.fromARGB(255, 255, 249, 196),
          onTap: provider.navigateBottomBar,
          height: 65.0,
          index: selectedIndex,
          items: const [
            Icon(Icons.home, size: 25),
            Icon(Icons.search, size: 25),
            Icon(Icons.bookmark, size: 25)
          ]),
    );
  }
}
