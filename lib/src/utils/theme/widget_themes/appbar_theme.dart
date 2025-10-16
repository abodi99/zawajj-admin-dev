import 'package:flutter/material.dart';
import 'package:zawajj/src/constants/colors.dart';

class TAppBarTheme {
  TAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: true,
    backgroundColor: tPrimaryColor,
    iconTheme: IconThemeData(color: tWhiteColor, size: 18.0),
    actionsIconTheme: IconThemeData(color: tWhiteColor, size: 18.0),
    titleTextStyle: TextStyle(
      color: tWhiteColor,
      fontSize: 15,
      fontWeight: FontWeight.bold,
    ),
  );

  static AppBarTheme darkAppBarTheme = const AppBarTheme(
    elevation: 0,
    centerTitle: true,
    backgroundColor: tSecondaryColor,
    iconTheme: IconThemeData(color: tPrimaryColor),
    actionsIconTheme: IconThemeData(color: tPrimaryColor, size: 18.0),
    titleTextStyle: TextStyle(
      color: tPrimaryColor,
      fontSize: 15,
      fontWeight: FontWeight.bold,
    ),
  );
}
