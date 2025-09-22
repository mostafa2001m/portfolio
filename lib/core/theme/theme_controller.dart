import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/data/config.dart';

class ThemeController extends GetxController {
  var isDarkMode = true.obs; // Observable for theme

  @override
  void onInit() {
    super.onInit();
    _loadThemeFromPrefs(); // Load theme preference on startup
  }

  // Toggles between light and dark mode
  void toggleTheme() async {
    isDarkMode.value = !isDarkMode.value; // Toggle theme
    _saveThemeToPrefs(isDarkMode.value); // Save preference
    Get.forceAppUpdate(); // Update UI
  }

  // Returns the current theme based on isDarkMode
  ThemeData get theme {
    return isDarkMode.value ? ThemeData.dark() : ThemeData.light();
  }

  // Save theme preference to SharedPreferences
  Future<void> _saveThemeToPrefs(bool isDarkMode) async {
    Config().setTheme(isDarkMode ? 'dark' : 'light');
  }

  // Load theme preference from SharedPreferences
  Future<void> _loadThemeFromPrefs() async {
    isDarkMode.value = await Config().getTheme() == 'dark';
  }
}
