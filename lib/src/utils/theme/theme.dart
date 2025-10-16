import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/utils/theme/widget_themes/bottemNavigationBar_theme.dart';
import 'package:zawajj/src/utils/theme/widget_themes/flooatingactionbutton_theme.dart';
import 'package:zawajj/src/utils/theme/widget_themes/navigationBar_theme.dart';

import 'widget_themes/appbar_theme.dart';
import 'widget_themes/elevated_button_theme.dart';
import 'widget_themes/outlined_button_theme.dart';
import 'widget_themes/text_field_theme.dart';
import 'widget_themes/text_theme%20.dart';

class TAppTheme {
  TAppTheme._();

  static ThemeData lightTheme = ThemeData(
    primaryColor: tPrimaryColor,
    brightness: Brightness.light,
    textTheme: TTextTheme.lightTextTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    navigationBarTheme: TNavigationBarTheme.lightTheme,
    floatingActionButtonTheme:
        TFloatingActionButtonTheme.lightFloatingActionButtonTheme,
    fontFamily: GoogleFonts.montserrat().fontFamily,
    bottomNavigationBarTheme: TBottomNavigationBarTheme.lightTheme,
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: tSecondaryColor,
   
    brightness: Brightness.dark,
    textTheme: TTextTheme.darkTextTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
    navigationBarTheme: TNavigationBarTheme.darkTheme,
    floatingActionButtonTheme:
        TFloatingActionButtonTheme.darkFloatingActionButtonTheme,
    fontFamily: GoogleFonts.montserrat().fontFamily,
        bottomNavigationBarTheme: TBottomNavigationBarTheme.darkTheme,

  );
}
