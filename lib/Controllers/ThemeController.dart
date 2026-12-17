import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  final _isDarkMode = false.obs;
  bool get isDarkMode => _isDarkMode.value;

  late SharedPreferences pref;

  @override
  void onInit() {
    super.onInit();
    _applyTheme();
  }

  void toggleTheme() async {
    _isDarkMode.value = !_isDarkMode.value;
    pref = await SharedPreferences.getInstance();
    _isDarkMode.value = await pref.setBool('isDarkMode', _isDarkMode.value);
    _applyTheme();
  }

  void _applyTheme() async {
    pref = await SharedPreferences.getInstance();
    _isDarkMode.value = pref.getBool('isDarkMode') ?? false;

    Get.changeThemeMode(_isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    Get.forceAppUpdate();
  }
}
