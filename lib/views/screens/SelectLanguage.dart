import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Controllers/SelectLanguageController.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthOutlineButton.dart';

class SelectLanguage extends GetView<SelectLanguageController> {
  SelectLanguage({super.key});
  late SharedPreferences _prefs;

  // Draws a larger emoji flag over the left edge of a language button.
  // The buttons only take a String label, so a flag inside the label would
  // be stuck at the label's font size. IgnorePointer lets taps on the flag
  // reach the button underneath.
  Widget _withFlag(String flag, Widget button) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        button,
        Positioned(
          left: 16.0.w,
          child: IgnorePointer(
            child: Text(flag, style: TextStyle(fontSize: 26.sp)),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.context!.appColors.appbackgroundColor,
      body: Stack(
        children: [
          Obx(() {
            return Padding(
              padding: EdgeInsets.only(top: 50.0.h),
              child: Align(
                  alignment: Alignment.topCenter,
                  child: SvgPicture.asset(
                    Constants.isDarkMode.value
                        ? "lib/assets/icons/auftragnowIconWhiteRed.svg"
                        : "lib/assets/icons/auftragnowRedBalck.svg",
                    fit: BoxFit.contain,
                  )),
            );
          }),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(() {
                  return Padding(
                    padding: EdgeInsets.all(16.0.r),
                    child: SvgPicture.asset(
                      Constants.isDarkMode.value
                          ? 'lib/assets/icons/selectLangImageDark.svg'
                          : 'lib/assets/icons/selectLangImageLight.svg',
                      height: 180.0.h,
                      width: 100.0.w,
                      fit: BoxFit.contain,
                    ),
                  );
                }),
                Text(Strings.selectLanguageText(context),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Get.context!.appColors.blackColor,
                        fontSize: 29.0.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins')),
                Padding(
                  padding: EdgeInsets.all(8.0.r),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12.0.r),
                        child: _withFlag(
                            "🇩🇪",
                            FullWidthButtonPrimary(
                                text: Strings.germanText(context),
                                fontsize: 17.0,
                                color: MyColors.themeRedColor,
                                onPressed: () async {
                                  _prefs =
                                      await SharedPreferences.getInstance();
                                  await _prefs.setString("language", "de");
                                  Get.updateLocale(const Locale('de'));
                                  Constants.selectedLang = 'de';
                                  Get.offAllNamed(AppLinks.onboard_screen);
                                })),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 12.0.w, right: 12.0.w),
                        child: _withFlag(
                            "🇬🇧",
                            FullWidthOutlineButton(
                                text: Strings.englishText(context),
                                fontsize: 17.0,
                                color: MyColors.themeRedColor,
                                onPressed: () async {
                                  _prefs =
                                      await SharedPreferences.getInstance();
                                  await _prefs.setString("language", "en");
                                  Get.updateLocale(const Locale('en'));
                                  Constants.selectedLang = 'en';
                                  Get.offAllNamed(AppLinks.onboard_screen);
                                })),
                      ),
                      SizedBox(height: 12.0.h),
                      Padding(
                        padding: EdgeInsets.only(left: 12.0.w, right: 12.0.w),
                        child: _withFlag(
                            "🇵🇹",
                            FullWidthOutlineButton(
                                text: Strings.portugueseText(context),
                                fontsize: 17.0,
                                color: MyColors.themeRedColor,
                                onPressed: () async {
                                  _prefs =
                                      await SharedPreferences.getInstance();
                                  await _prefs.setString("language", "pt");
                                  Get.updateLocale(const Locale('pt'));
                                  Constants.selectedLang = 'pt';
                                  Get.offAllNamed(AppLinks.onboard_screen);
                                })),
                      ),
                      SizedBox(height: 12.0.h),
                      Padding(
                        padding: EdgeInsets.only(left: 12.0.w, right: 12.0.w),
                        child: _withFlag(
                            "🇹🇷",
                            FullWidthOutlineButton(
                                text: Strings.turkishText(context),
                                fontsize: 17.0,
                                color: MyColors.themeRedColor,
                                onPressed: () async {
                                  _prefs =
                                      await SharedPreferences.getInstance();
                                  await _prefs.setString("language", "tr");
                                  Get.updateLocale(const Locale('tr'));
                                  Constants.selectedLang = 'tr';
                                  Get.offAllNamed(AppLinks.onboard_screen);
                                })),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
