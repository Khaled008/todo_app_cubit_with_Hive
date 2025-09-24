import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  static const String _themePrefKey = 'isDarkMode';

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool(_themePrefKey) ?? false;
    emit(isDarkMode ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleTheme() async {
    final newThemeMode =
        state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    emit(newThemeMode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themePrefKey, newThemeMode == ThemeMode.dark);
  }
}
