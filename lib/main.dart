import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/pages/app_theme.dart';
import 'package:weather_app/pages/bottom_navbar.dart';
import 'package:weather_app/pages/home_page.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/saved_provider.dart';
import 'package:weather_app/providers/theme_provider.dart';
import "package:google_fonts/google_fonts.dart";
import 'package:weather_app/providers/navigation_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  final isDarkMode = prefs.getBool('isDarkMode') ?? false;

  runApp(
    MultiProvider(
    providers: [
      ChangeNotifierProvider(
          create: (context) => ThemeProvider(isDarkMode: isDarkMode)),
      ChangeNotifierProvider(create: (context) => ApiProvider()),
      ChangeNotifierProvider(
        create: (context) => NavigationProvider(),
      ),
      ChangeNotifierProvider(create: (context) {
        final savedProvider = SavedProvider();
        savedProvider.loadCities();
        return savedProvider;
      },)
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return ScreenUtilInit(
      designSize: const Size(375, 812), // base design standard(iphone X)
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
        title: 'Flutter Demo',
        themeMode: themeProvider.themeMode,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: const BottomNavbar(),
        debugShowCheckedModeBanner: false,
      );
      },
    );
  }
}
