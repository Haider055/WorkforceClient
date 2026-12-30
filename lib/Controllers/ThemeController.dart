import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';

class ThemeController extends GetxController {
  final _isDarkMode = false.obs;
  bool get isDarkMode => _isDarkMode.value;

  late SharedPreferences pref;

  @override
  void onInit() {
    super.onInit();
  }

  /// Switches the theme and saves it as the user's own choice.
  Future<void> toggleTheme() async {
    final isDark = !_isDarkMode.value;
    Commons.showProgressDialog(Get.context!);
    _applyTheme(isDark);
  }

  Future<void> applySystemTheme() async {
    pref = await SharedPreferences.getInstance();
    final systemIsDark =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
            Brightness.dark;
    _applyTheme(pref.getBool('isDarkMode') ?? systemIsDark);
  }

  void _applyTheme(bool isDark) async {
    _isDarkMode.value = isDark;
    Get.changeThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
    pref = await SharedPreferences.getInstance();
    await pref.setBool('isDarkMode', isDark);
    Constants.isDarkMode.value = isDark;
    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        Get.forceAppUpdate();
        Commons.hideProgressDialog();
      },
    );
  }
}
