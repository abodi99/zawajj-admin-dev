import 'package:flutter/material.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/sizes.dart';

/* -- Light & Dark Floating Action Button Themes -- */
class TFloatingActionButtonTheme {
  TFloatingActionButtonTheme._(); // To avoid creating instances

  /* -- Light Theme -- */
  static final lightFloatingActionButtonTheme = FloatingActionButtonThemeData(
    backgroundColor: tPrimaryColor,
    foregroundColor: tWhiteColor,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(tBorderRadius),
    ),
  );

  /* -- Dark Theme -- */
  static final darkFloatingActionButtonTheme = FloatingActionButtonThemeData(
    backgroundColor: tSecondaryColor,
    foregroundColor: tPrimaryColor,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(tBorderRadius),
    ),
  );
}
