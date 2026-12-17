import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class AppThemes {
  static final light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(MyColors.appbackgroundColor),
    primaryColor: const Color(MyColors.themeRedColor),
    cardColor: const Color(MyColors.cardGrayColor100),
    dividerColor: const Color(MyColors.cardGrayColor200),
    fontFamily: 'Poppins',
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(MyColors.whiteColor),
      foregroundColor: Color(MyColors.blackColor),
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Color(MyColors.whiteColor),
      ),
    ),
    extensions: [AppColorsExtension.light],
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(MyColors.darkAppbackgroundColor),
    primaryColor: const Color(MyColors.themeRedColor),
    cardColor: const Color(MyColors.darkCardGrayColor100),
    dividerColor: const Color(MyColors.darkCardGrayColor200),
    fontFamily: 'Poppins',
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(MyColors.darkAppbackgroundColor),
      foregroundColor: Color(MyColors.darkBlackColor),
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Color(MyColors.darkAppbackgroundColor),
      ),
    ),
    extensions: [AppColorsExtension.dark],
  );
}
