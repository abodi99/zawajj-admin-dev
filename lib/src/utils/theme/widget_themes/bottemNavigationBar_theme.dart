import 'package:flutter/material.dart';
import 'package:zawajj/src/constants/colors.dart';

class TBottomNavigationBarTheme {
  TBottomNavigationBarTheme._();

  static BottomNavigationBarThemeData get lightTheme => BottomNavigationBarThemeData(
        backgroundColor: tPrimaryColor,
        selectedItemColor: tWhiteColor,
        unselectedItemColor: tSecondaryColor,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      );

  static BottomNavigationBarThemeData get darkTheme => BottomNavigationBarThemeData(
        backgroundColor: tSecondaryColor,
        selectedItemColor: tWhiteColor,
        unselectedItemColor: tPrimaryColor,
        selectedLabelStyle: const TextStyle(
          color: tPrimaryColor,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          color: tPrimaryColor,
          fontSize: 12,
        ),
      );
}
