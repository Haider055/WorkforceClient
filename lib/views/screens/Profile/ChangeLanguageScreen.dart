import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/ChangeLanguageController.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class ChangeLanguageScreen extends GetView<ChangeLanguageController> {
  const ChangeLanguageScreen({super.key});

  // Resolve the language name from the current context so it updates
  // immediately when the locale changes.
  String _localizedLangName(BuildContext context, Lang lang) {
    switch (lang.code) {
      case "en":
        return Strings.englishText(context);
      case "de":
        return Strings.germanText(context);
      case "tr":
        return Strings.turkishText(context);
      case "pt":
        return Strings.portugueseText(context);
      default:
        return lang.name;
    }
  }

  // Emoji flags render natively on iOS and Android, so no image assets
  // are needed.
  String _flagFor(Lang lang) {
    switch (lang.code) {
      case "en":
        return "🇬🇧";
      case "de":
        return "🇩🇪";
      case "tr":
        return "🇹🇷";
      case "pt":
        return "🇵🇹";
      default:
        return "🌐";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: MediaQuery.of(context).size.width,
        leading: Container(
          decoration: BoxDecoration(
            color: Get.context!.appColors.whiteColor,
            border: Border(
              bottom: BorderSide(
                  color: Get.context!.appColors.blackColor.withOpacity(0.5),
                  width: 0.2),
            ),
          ),
          child: Center(
            child: Stack(
              children: [
                Center(
                    child: HeadingTextW600(
                  text: Strings.changeLanguageText(context),
                  centerAlign: false,
                  size: 16,
                  minSize: 12,
                )),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(left: 12.0.w),
                    child: const Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(Icons.arrow_back_ios)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: Get.context!.appColors.whiteColor,
      body: Obx(() {
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.all(12.0.r),
              child: Card(
                elevation: 0,
                color: Get.context!.appColors.cardGrayColor100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.0.w, top: 12.h),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: HeadingTextW500(
                            text: Strings.selectLanguageText(context),
                            centerAlign: false,
                            size: 16,
                            minSize: 12),
                      ),
                    ),
                    for (final lang in controller.languages)
                      Padding(
                        padding: EdgeInsets.only(
                            left: 16.0.w,
                            right: 16.0.w,
                            top: 5.0.h,
                            bottom:
                                lang == controller.languages.last ? 8.0.h : 0),
                        child: Card(
                          elevation: 0,
                          color: controller.selectedLang.value == lang.code
                              ? Get.context!.appColors.colorRed200
                              : Get.context!.appColors.whiteColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0.r),
                            side: BorderSide(
                              color: controller.selectedLang.value == lang.code
                                  ? const Color(MyColors.themeRedColor)
                                  : Get.context!.appColors.darkGrayColor,
                            ),
                          ),
                          child: RadioListTile(
                            title: Row(
                              children: [
                                Text(
                                  _flagFor(lang),
                                  style: TextStyle(fontSize: 22.sp),
                                ),
                                SizedBox(width: 10.0.w),
                                Expanded(
                                  child: AutoSizeText(
                                      _localizedLangName(context, lang),
                                      minFontSize: 11,
                                      maxFontSize: 14,
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          color:
                                              Get.context!.appColors.blackColor,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins')),
                                ),
                              ],
                            ),
                            value: lang.code,
                            groupValue: controller.selectedLang.value,
                            selected:
                                controller.selectedLang.value == lang.code,
                            activeColor: const Color(MyColors.themeRedColor),
                            tileColor: Get.context!.appColors.whiteColor,
                            onChanged: (value) {
                              controller.setLanguage(lang.code);
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}
