// theme.dart
import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF565C95); // Purple for app bar
const Color backgroundColor = Color(0xFFF5F5F5); // Light gray background
const Color tabSelectedColor = Color(0xFF3F51B5); // Blue for selected tab
const Color tabSelectedTextColor = Colors.white;
const Color tabUnselectedTextColor = Colors.black;
const Color searchBackground = Colors.white;
const Color cardBackground = Colors.white;
const Color shadowColor = Color(0xFFE0E0E0);

ThemeData appTheme = ThemeData(
  primaryColor: primaryColor,
  scaffoldBackgroundColor: backgroundColor,
  appBarTheme: AppBarTheme(
    color: primaryColor,
    elevation: 0,
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Colors.black87),
    bodyMedium: TextStyle(color: Colors.grey[700]),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    filled: true,
    fillColor: searchBackground,
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: EdgeInsets.symmetric(vertical: 16),
    ),
  ),
);