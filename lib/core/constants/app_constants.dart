import 'package:flutter/material.dart';

class AppConstants {
  // Colors
  static const Color primaryColor = Color(0xFF6200EE);
  static const Color secondaryColor = Color(0xFF03DAC6);
  static const Color errorColor = Color(0xFFB00020);
  
  // Strings
  static const String appName = 'Gestor Financiero';
  static const String currencySymbol = '\$';
  
  // Hive Boxes
  static const String transactionBox = 'transactions';
  static const String categoryBox = 'categories';
  static const String settingsBox = 'settings';
}
