import 'package:flutter/material.dart';
import 'package:zawajj/src/constants/colors.dart';

class TNavigationBarTheme {
  TNavigationBarTheme._();

  static NavigationBarThemeData get lightTheme => NavigationBarThemeData(
        backgroundColor: tPrimaryColor, // Replace with your tprimary color
        indicatorColor: tSecondaryColor,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
        iconTheme: WidgetStateProperty.all(
          const IconThemeData(
            color: Colors.white,
            size: 24,
          ),
        ),
      );

  static NavigationBarThemeData get darkTheme => NavigationBarThemeData(
        backgroundColor: tSecondaryColor, // Replace with your tsecondary color
        indicatorColor: tWhiteColor,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(
            color: tPrimaryColor,
            fontSize: 12,
          ),
        ),
        iconTheme: WidgetStateProperty.all(
          const IconThemeData(
            color: tPrimaryColor,
            size: 24,
          ),
        ),
      );
}
