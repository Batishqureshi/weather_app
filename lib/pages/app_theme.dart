import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Light Mode
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
        titleTextStyle:
            GoogleFonts.montserrat(color: Colors.brown.shade600, fontSize: 25),
        color: const Color.fromARGB(255, 255, 249, 196)),
    scaffoldBackgroundColor: Colors.white,
    cardColor: const Color.fromARGB(255, 247, 242, 250),
    
    listTileTheme: ListTileThemeData(
              tileColor: const Color.fromARGB(255, 247, 242, 250),

        leadingAndTrailingTextStyle:
            GoogleFonts.montserrat(fontSize: 15, color: Colors.brown.shade600,fontWeight: FontWeight.bold)),
    textTheme: TextTheme(
      bodyLarge:
          GoogleFonts.montserrat(fontSize: 30, color: Colors.brown.shade600),
      bodyMedium:
          GoogleFonts.montserrat(fontSize: 25, color: Colors.brown.shade600),
    ),
    disabledColor: const Color.fromARGB(255, 255, 249, 196),
  
  );

  // Dark Mode
  static final ThemeData darkTheme = ThemeData.dark().copyWith(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.grey[900],
      cardColor:const Color.fromARGB(255, 29, 27, 32),
      appBarTheme: AppBarTheme(
          color: Colors.grey[900],
          titleTextStyle:
              GoogleFonts.montserrat(color: Colors.blueGrey, fontSize: 25)),
      listTileTheme: ListTileThemeData(
        tileColor: const Color.fromARGB(255, 29, 27, 32),
          leadingAndTrailingTextStyle:
              GoogleFonts.montserrat(fontSize: 15, color: Colors.blueGrey,fontWeight: FontWeight.bold)),
      textTheme: TextTheme(
          bodyLarge:
              GoogleFonts.montserrat(fontSize: 30, color: Colors.blueGrey),
          bodyMedium:
              GoogleFonts.montserrat(fontSize: 25, color: Colors.blueGrey),
          ),
          disabledColor: Colors.blueGrey
          );
          
}
