import 'package:flutter/material.dart';
import 'enum/theme_types.dart';

import 'themes/professional_blue_light_theme.dart';
import 'package:theme/themes/professional_blue_dark_theme.dart';

import 'themes/primary_light_theme.dart';
import 'package:theme/themes/primary_dark_theme.dart';

import 'themes/energetic_orange_light_theme.dart';
import 'package:theme/themes/energetic_orange_dark_theme.dart';

import 'themes/nature_green_light_theme.dart';
import 'package:theme/themes/nature_green_dark_theme.dart';

import 'themes/premium_purple_light_theme.dart';
import 'package:theme/themes/premium_purple_dark_theme.dart';

import 'themes/fresh_teal_light_theme.dart';
import 'package:theme/themes/fresh_teal_dark_theme.dart';

import 'themes/bold_red_light_theme.dart';
import 'package:theme/themes/bold_red_dark_theme.dart';

import 'themes/minimal_grey_light_theme.dart';
import 'package:theme/themes/minimal_grey_dark_theme.dart';

class CollectionTheme {
  ///Get collection theme
  static ThemeData getCollectionTheme(
      {ThemeTypes theme = ThemeTypes.professionalBlueLight,
      String font = "Roboto"}) {
    switch (theme) {
      // professionalBlue light
      case ThemeTypes.professionalBlueLight:
        return professionalBlueLightTheme(font: "Roboto");

      // professionalBlue dark
      case ThemeTypes.professionalBlueDark:
        return professionalBlueDarkTheme(font: "Roboto");

      // primary light
      case ThemeTypes.primaryLight:
        return primaryLightTheme(font: "Roboto");

      // primary dark
      case ThemeTypes.primaryDark:
        return primaryDarkTheme(font: "Roboto");

      // energeticOrange light
      case ThemeTypes.energeticOrangeLight:
        return energeticOrangeLightTheme(font: "Roboto");

      // energeticOrange dark
      case ThemeTypes.energeticOrangeDark:
        return energeticOrangeDarkTheme(font: "Roboto");

      // natureGreen light
      case ThemeTypes.natureGreenLight:
        return natureGreenLightTheme(font: "Roboto");

      // natureGreen dark
      case ThemeTypes.natureGreenDark:
        return natureGreenDarkTheme(font: "Roboto");

      // premiumPurple light
      case ThemeTypes.premiumPurpleLight:
        return premiumPurpleLightTheme(font: "Roboto");

      // premiumPurple dark
      case ThemeTypes.premiumPurpleDark:
        return premiumPurpleDarkTheme(font: "Roboto");

      // freshTeal light
      case ThemeTypes.freshTealLight:
        return freshTealLightTheme(font: "Roboto");

      // freshTeal dark
      case ThemeTypes.freshTealDark:
        return freshTealDarkTheme(font: "Roboto");

      // boldRed light
      case ThemeTypes.boldRedLight:
        return boldRedLightTheme(font: "Roboto");

      // boldRed dark
      case ThemeTypes.boldRedDark:
        return boldRedDarkTheme(font: "Roboto");

      // minimalGrey light
      case ThemeTypes.minimalGreyLight:
        return minimalGreyLightTheme(font: "Roboto");

      // minimalGrey dark
      case ThemeTypes.minimalGreyDark:
        return minimalGreyDarkTheme(font: "Roboto");

      default:
        return professionalBlueLightTheme(font: font);
    }
  }

  ///Singleton repository
  static final CollectionTheme _instance = CollectionTheme._internal();

  factory CollectionTheme() {
    return _instance;
  }

  CollectionTheme._internal();
}
