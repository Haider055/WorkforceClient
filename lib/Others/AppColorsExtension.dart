import 'package:flutter/material.dart';
import 'package:workforceclientapp/Others/MyColors.dart';

extension AppThemeExt on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final Color whiteColor;
  final Color appbackgroundColor;
  final Color lightGrayColor;
  final Color lightSilverColor;
  final Color grayColor;
  final Color silverColor;
  final Color cardGrayColor;
  final Color cardGrayColor100;
  final Color cardGrayColor200;
  final Color cardGrayColor300;
  final Color cardSkyColor100;
  final Color cardSkyColor700;
  final Color cardGrayColor50;
  final Color cardBlueColor50;
  final Color blackColor80;
  final Color blackColor;
  final Color midGrayColor;
  final Color darkGrayColor;
  final Color fieldBorderColor;
  final Color infoPinkColor;
  final Color infoYellowColor;
  final Color grayColor300;
  final Color infoPinkColor2;
  final Color colorNeutral100;
  final Color colorNeutral200;
  final Color colorNeutral700;
  final Color colorRed200;
  final Color cardColorSky200;
  final Color cardcolorOrange200;
  final Color grey600;
  final Color cardColorGreen700;
  final Color cardColorGreen200;
  final Color cardColorGreenLight;

  AppColorsExtension({
    required this.whiteColor,
    required this.appbackgroundColor,
    required this.lightGrayColor,
    required this.lightSilverColor,
    required this.grayColor,
    required this.silverColor,
    required this.cardGrayColor,
    required this.cardGrayColor100,
    required this.cardGrayColor200,
    required this.cardGrayColor300,
    required this.cardSkyColor100,
    required this.cardSkyColor700,
    required this.cardGrayColor50,
    required this.cardBlueColor50,
    required this.blackColor80,
    required this.blackColor,
    required this.midGrayColor,
    required this.darkGrayColor,
    required this.fieldBorderColor,
    required this.infoPinkColor,
    required this.infoYellowColor,
    required this.grayColor300,
    required this.infoPinkColor2,
    required this.colorNeutral100,
    required this.colorNeutral200,
    required this.colorNeutral700,
    required this.colorRed200,
    required this.cardColorSky200,
    required this.cardcolorOrange200,
    required this.grey600,
    required this.cardColorGreen700,
    required this.cardColorGreen200,
    required this.cardColorGreenLight,
  });

  // ─── Light ───
  static final light = AppColorsExtension(
    whiteColor: const Color(MyColors.whiteColor),
    appbackgroundColor: const Color(MyColors.appbackgroundColor),
    lightGrayColor: const Color(MyColors.lightGrayColor),
    lightSilverColor: const Color(MyColors.lightSilverColor),
    grayColor: const Color(MyColors.grayColor),
    silverColor: const Color(MyColors.silverColor),
    cardGrayColor: const Color(MyColors.cardGrayColor),
    cardGrayColor100: const Color(MyColors.cardGrayColor100),
    cardGrayColor200: const Color(MyColors.cardGrayColor200),
    cardGrayColor300: const Color(MyColors.cardGrayColor300),
    cardSkyColor100: const Color(MyColors.cardSkyColor100),
    cardSkyColor700: const Color(MyColors.cardSkyColor700),
    cardGrayColor50: const Color(MyColors.cardGrayColor50),
    cardBlueColor50: const Color(MyColors.cardBlueColor50),
    blackColor80: const Color(MyColors.blackColor80),
    blackColor: const Color(MyColors.blackColor),
    midGrayColor: const Color(MyColors.midGrayColor),
    darkGrayColor: const Color(MyColors.darkGrayColor),
    fieldBorderColor: const Color(MyColors.fieldBorderColor),
    infoPinkColor: const Color(MyColors.infoPinkColor),
    infoYellowColor: const Color(MyColors.infoYellowColor),
    grayColor300: const Color(MyColors.grayColor300),
    infoPinkColor2: const Color(MyColors.infoPinkColor2),
    colorNeutral100: const Color(MyColors.colorNeutral100),
    colorNeutral200: const Color(MyColors.colorNeutral200),
    colorNeutral700: const Color(MyColors.colorNeutral700),
    colorRed200: const Color(MyColors.colorRed200),
    cardColorSky200: const Color(MyColors.cardColorSky200),
    cardcolorOrange200: const Color(MyColors.cardcolorOrange200),
    grey600: const Color(MyColors.grey600),
    cardColorGreen700: const Color(MyColors.cardColorGreen700),
    cardColorGreen200: const Color(MyColors.cardColorGreen200),
    cardColorGreenLight: const Color(MyColors.cardColorGreenLight),
  );

  // ─── Dark ───
  static final dark = AppColorsExtension(
    whiteColor: const Color(MyColors.darkWhiteColor),
    appbackgroundColor: const Color(MyColors.darkAppbackgroundColor),
    lightGrayColor: const Color(MyColors.darkLightGrayColor),
    lightSilverColor: const Color(MyColors.darkLightSilverColor),
    grayColor: const Color(MyColors.darkGrayColorAlt),
    silverColor: const Color(MyColors.darkSilverColor),
    cardGrayColor: const Color(MyColors.darkCardGrayColor),
    cardGrayColor100: const Color(MyColors.darkCardGrayColor100),
    cardGrayColor200: const Color(MyColors.darkCardGrayColor200),
    cardGrayColor300: const Color(MyColors.darkCardGrayColor300),
    cardSkyColor100: const Color(MyColors.darkCardSkyColor100),
    cardSkyColor700: const Color(MyColors.darkCardSkyColor700),
    cardGrayColor50: const Color(MyColors.darkCardGrayColor50),
    cardBlueColor50: const Color(MyColors.darkCardBlueColor50),
    blackColor80: const Color(MyColors.darkBlackColor80),
    blackColor: const Color(MyColors.darkBlackColor),
    midGrayColor: const Color(MyColors.darkMidGrayColor),
    darkGrayColor: const Color(MyColors.darkDarkGrayColor),
    fieldBorderColor: const Color(MyColors.darkFieldBorderColor),
    infoPinkColor: const Color(MyColors.darkInfoPinkColor),
    infoYellowColor: const Color(MyColors.darkInfoYellowColor),
    grayColor300: const Color(MyColors.darkGrayColor300),
    infoPinkColor2: const Color(MyColors.darkInfoPinkColor2),
    colorNeutral100: const Color(MyColors.darkColorNeutral100),
    colorNeutral200: const Color(MyColors.darkColorNeutral200),
    colorNeutral700: const Color(MyColors.darkColorNeutral700),
    colorRed200: const Color(MyColors.darkColorRed200),
    cardColorSky200: const Color(MyColors.darkCardColorSky200),
    cardcolorOrange200: const Color(MyColors.darkCardcolorOrange200),
    grey600: const Color(MyColors.darkGrey600),
    cardColorGreen700: const Color(MyColors.darkCardColorGreen700),
    cardColorGreen200: const Color(MyColors.darkCardColorGreen200),
    cardColorGreenLight: const Color(MyColors.darkCardColorGreenLight),
  );

  @override
  AppColorsExtension copyWith({
    Color? whiteColor,
    Color? appbackgroundColor,
    Color? lightGrayColor,
    Color? lightSilverColor,
    Color? grayColor,
    Color? silverColor,
    Color? cardGrayColor,
    Color? cardGrayColor100,
    Color? cardGrayColor200,
    Color? cardGrayColor300,
    Color? cardSkyColor100,
    Color? cardSkyColor700,
    Color? cardGrayColor50,
    Color? cardBlueColor50,
    Color? blackColor80,
    Color? blackColor,
    Color? midGrayColor,
    Color? darkGrayColor,
    Color? fieldBorderColor,
    Color? infoPinkColor,
    Color? infoYellowColor,
    Color? grayColor300,
    Color? infoPinkColor2,
    Color? colorNeutral100,
    Color? colorNeutral200,
    Color? colorNeutral700,
    Color? colorRed200,
    Color? cardColorSky200,
    Color? cardcolorOrange200,
    Color? grey600,
    Color? cardColorGreen700,
    Color? cardColorGreen200,
    Color? cardColorGreenLight,
  }) {
    return AppColorsExtension(
      whiteColor: whiteColor ?? this.whiteColor,
      appbackgroundColor: appbackgroundColor ?? this.appbackgroundColor,
      lightGrayColor: lightGrayColor ?? this.lightGrayColor,
      lightSilverColor: lightSilverColor ?? this.lightSilverColor,
      grayColor: grayColor ?? this.grayColor,
      silverColor: silverColor ?? this.silverColor,
      cardGrayColor: cardGrayColor ?? this.cardGrayColor,
      cardGrayColor100: cardGrayColor100 ?? this.cardGrayColor100,
      cardGrayColor200: cardGrayColor200 ?? this.cardGrayColor200,
      cardGrayColor300: cardGrayColor300 ?? this.cardGrayColor300,
      cardSkyColor100: cardSkyColor100 ?? this.cardSkyColor100,
      cardSkyColor700: cardSkyColor700 ?? this.cardSkyColor700,
      cardGrayColor50: cardGrayColor50 ?? this.cardGrayColor50,
      cardBlueColor50: cardBlueColor50 ?? this.cardBlueColor50,
      blackColor80: blackColor80 ?? this.blackColor80,
      blackColor: blackColor ?? this.blackColor,
      midGrayColor: midGrayColor ?? this.midGrayColor,
      darkGrayColor: darkGrayColor ?? this.darkGrayColor,
      fieldBorderColor: fieldBorderColor ?? this.fieldBorderColor,
      infoPinkColor: infoPinkColor ?? this.infoPinkColor,
      infoYellowColor: infoYellowColor ?? this.infoYellowColor,
      grayColor300: grayColor300 ?? this.grayColor300,
      infoPinkColor2: infoPinkColor2 ?? this.infoPinkColor2,
      colorNeutral100: colorNeutral100 ?? this.colorNeutral100,
      colorNeutral200: colorNeutral200 ?? this.colorNeutral200,
      colorNeutral700: colorNeutral700 ?? this.colorNeutral700,
      colorRed200: colorRed200 ?? this.colorRed200,
      cardColorSky200: cardColorSky200 ?? this.cardColorSky200,
      cardcolorOrange200: cardcolorOrange200 ?? this.cardcolorOrange200,
      grey600: grey600 ?? this.grey600,
      cardColorGreen700: cardColorGreen700 ?? this.cardColorGreen700,
      cardColorGreen200: cardColorGreen200 ?? this.cardColorGreen200,
      cardColorGreenLight: cardColorGreenLight ?? this.cardColorGreenLight,
    );
  }

  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      whiteColor: Color.lerp(whiteColor, other.whiteColor, t)!,
      appbackgroundColor:
          Color.lerp(appbackgroundColor, other.appbackgroundColor, t)!,
      lightGrayColor: Color.lerp(lightGrayColor, other.lightGrayColor, t)!,
      lightSilverColor:
          Color.lerp(lightSilverColor, other.lightSilverColor, t)!,
      grayColor: Color.lerp(grayColor, other.grayColor, t)!,
      silverColor: Color.lerp(silverColor, other.silverColor, t)!,
      cardGrayColor: Color.lerp(cardGrayColor, other.cardGrayColor, t)!,
      cardGrayColor100:
          Color.lerp(cardGrayColor100, other.cardGrayColor100, t)!,
      cardGrayColor200:
          Color.lerp(cardGrayColor200, other.cardGrayColor200, t)!,
      cardGrayColor300:
          Color.lerp(cardGrayColor300, other.cardGrayColor300, t)!,
      cardSkyColor100: Color.lerp(cardSkyColor100, other.cardSkyColor100, t)!,
      cardSkyColor700: Color.lerp(cardSkyColor700, other.cardSkyColor700, t)!,
      cardGrayColor50: Color.lerp(cardGrayColor50, other.cardGrayColor50, t)!,
      cardBlueColor50: Color.lerp(cardBlueColor50, other.cardBlueColor50, t)!,
      blackColor80: Color.lerp(blackColor80, other.blackColor80, t)!,
      blackColor: Color.lerp(blackColor, other.blackColor, t)!,
      midGrayColor: Color.lerp(midGrayColor, other.midGrayColor, t)!,
      darkGrayColor: Color.lerp(darkGrayColor, other.darkGrayColor, t)!,
      fieldBorderColor:
          Color.lerp(fieldBorderColor, other.fieldBorderColor, t)!,
      infoPinkColor: Color.lerp(infoPinkColor, other.infoPinkColor, t)!,
      infoYellowColor: Color.lerp(infoYellowColor, other.infoYellowColor, t)!,
      grayColor300: Color.lerp(grayColor300, other.grayColor300, t)!,
      infoPinkColor2: Color.lerp(infoPinkColor2, other.infoPinkColor2, t)!,
      colorNeutral100: Color.lerp(colorNeutral100, other.colorNeutral100, t)!,
      colorNeutral200: Color.lerp(colorNeutral200, other.colorNeutral200, t)!,
      colorNeutral700: Color.lerp(colorNeutral700, other.colorNeutral700, t)!,
      colorRed200: Color.lerp(colorRed200, other.colorRed200, t)!,
      cardColorSky200: Color.lerp(cardColorSky200, other.cardColorSky200, t)!,
      cardcolorOrange200:
          Color.lerp(cardcolorOrange200, other.cardcolorOrange200, t)!,
      grey600: Color.lerp(grey600, other.grey600, t)!,
      cardColorGreen700:
          Color.lerp(cardColorGreen700, other.cardColorGreen700, t)!,
      cardColorGreen200:
          Color.lerp(cardColorGreen200, other.cardColorGreen200, t)!,
      cardColorGreenLight:
          Color.lerp(cardColorGreenLight, other.cardColorGreenLight, t)!,
    );
  }
}
