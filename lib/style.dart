import 'package:flutter/material.dart';

ThemeData style = ThemeData(
  scaffoldBackgroundColor: Color(0xFFFFF9E6),
  primaryColor: Color(0xFFFFF9E6),

  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFFFFD54F),
    elevation: 0,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 24,

      fontWeight: FontWeight.w600,
    ),

    iconTheme: IconThemeData(color: Colors.white),
  ),

  cardColor: Colors.white,
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0xFFFFB300),
  ),

  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF333333), fontFamily: 'Poppins'),
    bodyMedium: TextStyle(color: Color.fromARGB(255, 39, 38, 38)),
  ),

  inputDecorationTheme: InputDecorationThemeData(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  ),
);
