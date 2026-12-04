import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  Rx<ThemeMode> currentTheme = ThemeMode.dark.obs;

  void changeTheme(ThemeMode selected) {
    currentTheme.value = selected;

    Get.changeThemeMode(selected);
  }
}
