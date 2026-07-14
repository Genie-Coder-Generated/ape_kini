import 'package:flutter/material.dart';
import 'package:theme/enum/theme_types.dart';

import 'enum/dark_option.dart';
import 'models/theme_model.dart';
import 'theme_collection.dart';

class AppTheme {
  ///Optional Color
  static Color blueColor = const Color.fromRGBO(93, 173, 226, 1);
  static Color pinkColor = const Color.fromRGBO(165, 105, 189, 1);
  static Color greenColor = const Color.fromRGBO(88, 214, 141, 1);
  static Color yellowColor = const Color.fromRGBO(253, 198, 10, 1);
  static Color kashmirColor = const Color.fromRGBO(93, 109, 126, 1);

  ///Default font
  static String currentFont = "Roboto";

  ///List Font support
  static List<String> fontSupport = [
    "Roboto",
    "Roboto",
    "Roboto",
    "Roboto",
    "Roboto",
    "Roboto",
    "Roboto",
    "Roboto",
  ];

  ///Dark Theme option
  static DarkOption darkThemeOption = DarkOption.dynamic;

  ///Default  Theme
  static ThemeModel currentTheme = ThemeModel.fromJson(<String, dynamic>{
    "name": "Professional Blue",
    "color": const Color(0xff2e5090),
    "light": ThemeTypes.professionalBlueLight,
    "dark": ThemeTypes.professionalBlueDark,
  });

  ///List Theme Support in Application
  static List themeSupport = [
    {
      "name": "professional_blue",
      "color": const Color(0xff2e5090),
      "light": ThemeTypes.professionalBlueLight,
      "dark": ThemeTypes.professionalBlueDark,
    },
    {
      "name": "primary",
      "color": const Color(0xff4a90e2),
      "light": ThemeTypes.primaryLight,
      "dark": ThemeTypes.primaryDark,
    },
    {
      "name": "energetic_orange",
      "color": const Color(0xffff6b35),
      "light": ThemeTypes.energeticOrangeLight,
      "dark": ThemeTypes.energeticOrangeDark,
    },
    {
      "name": "nature_green",
      "color": const Color(0xff2e7d32),
      "light": ThemeTypes.natureGreenLight,
      "dark": ThemeTypes.natureGreenDark,
    },
    {
      "name": "premium_purple",
      "color": const Color(0xff6a1b9a),
      "light": ThemeTypes.premiumPurpleLight,
      "dark": ThemeTypes.premiumPurpleDark,
    },
    {
      "name": "fresh_teal",
      "color": const Color(0xff00897b),
      "light": ThemeTypes.freshTealLight,
      "dark": ThemeTypes.freshTealDark,
    },
    {
      "name": "bold_red",
      "color": const Color(0xffc62828),
      "light": ThemeTypes.boldRedLight,
      "dark": ThemeTypes.boldRedDark,
    },
    {
      "name": "minimal_grey",
      "color": const Color(0xff424242),
      "light": ThemeTypes.minimalGreyLight,
      "dark": ThemeTypes.minimalGreyDark,
    },
  ].map((item) => ThemeModel.fromJson(item)).toList();

  static ThemeData lightTheme = CollectionTheme.getCollectionTheme(
    theme: currentTheme.lightTheme,
  );

  static ThemeData darkTheme = CollectionTheme.getCollectionTheme(
    theme: currentTheme.darkTheme,
  );

  ///Singleton repository
  static final AppTheme _instance = AppTheme._internal();

  factory AppTheme() {
    return _instance;
  }

  AppTheme._internal();
}
