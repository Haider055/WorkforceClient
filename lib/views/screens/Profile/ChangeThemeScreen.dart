import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/ThemeController.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class _ThemeOption {
  final String name;
  final String code;
  final IconData icon;
  const _ThemeOption(this.name, this.code, this.icon);
}

class ChangeThemeScreen extends GetView<ThemeController> {
  const ChangeThemeScreen({super.key});

  static final List<_ThemeOption> _themes = [
    _ThemeOption(
        Strings.lightText(Get.context!), "light", Icons.light_mode_rounded),
    _ThemeOption(
        Strings.darkText(Get.context!), "dark", Icons.dark_mode_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Scaffold(
      appBar: AppBar(
        leadingWidth: MediaQuery.of(context).size.width,
        leading: Container(
          decoration: BoxDecoration(
            color: appColors.whiteColor,
            border: Border(
              bottom: BorderSide(
                  color: appColors.blackColor.withOpacity(0.5), width: 0.2),
            ),
          ),
          child: Center(
            child: Stack(
              children: [
                Center(
                    child: HeadingTextW600(
                  text: Strings.themeText(context),
                  centerAlign: false,
                  size: 16,
                  minSize: 12,
                )),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Padding(
                    padding: EdgeInsets.only(left: 12.0.w),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(Icons.arrow_back_ios,
                            color: appColors.blackColor)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: appColors.whiteColor,
      body: Obx(() {
        final currentTheme = controller.isDarkMode ? "dark" : "light";

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.all(12.0.r),
              child: Card(
                elevation: 0,
                color: appColors.cardGrayColor100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.0.w, top: 12.h),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: HeadingTextW500(
                            text: Strings.selectThemeText(context),
                            centerAlign: false,
                            size: 16,
                            minSize: 12),
                      ),
                    ),
                    for (final theme in _themes)
                      Padding(
                        padding: EdgeInsets.only(
                            left: 16.0.w,
                            right: 16.0.w,
                            top: 5.0.h,
                            bottom: theme == _themes.last ? 8.0.h : 0),
                        child: Card(
                          elevation: 0,
                          color: currentTheme == theme.code
                              ? appColors.colorRed200
                              : appColors.whiteColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0.r),
                            side: BorderSide(
                              color: currentTheme == theme.code
                                  ? const Color(MyColors.themeRedColor)
                                  : appColors.darkGrayColor,
                            ),
                          ),
                          child: RadioListTile<String>(
                            title: Row(
                              children: [
                                Icon(
                                  theme.icon,
                                  size: 22.sp,
                                  color: currentTheme == theme.code
                                      ? const Color(MyColors.themeRedColor)
                                      : appColors.darkGrayColor,
                                ),
                                SizedBox(width: 10.0.w),
                                Expanded(
                                  child: AutoSizeText(theme.name,
                                      minFontSize: 11,
                                      maxFontSize: 14,
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          color: appColors.blackColor,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins')),
                                ),
                              ],
                            ),
                            value: theme.code,
                            groupValue: currentTheme,
                            selected: currentTheme == theme.code,
                            activeColor: const Color(MyColors.themeRedColor),
                            tileColor: appColors.whiteColor,
                            onChanged: (value) {
                              if (value == "dark" && !controller.isDarkMode) {
                                controller.toggleTheme();
                              } else if (value == "light" &&
                                  controller.isDarkMode) {
                                controller.toggleTheme();
                              }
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
