import 'dart:convert';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zapzap/core/theme/app_theme_model.dart';

class ThemeService {
  static final ThemeService instance = ThemeService._();
  static const _key = 'app_theme';

  ThemeService._() {
    _loadTheme();
  }

  final ValueNotifier<AppThemeModel> theme = ValueNotifier(const AppThemeModel());

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeJson = prefs.getString(_key);
    if (themeJson != null) {
      final map = jsonDecode(themeJson) as Map<String, dynamic>;
      theme.value = AppThemeModel.fromMap(map);
    }
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(theme.value.toMap()));
  }

  void setPrimaryColor(Color color) {
    theme.value = theme.value.copyWith(primaryColor: color);
    _saveTheme();
  }

  void setBackgroundColor(Color color) {
    theme.value = theme.value.copyWith(backgroundColor: color);
    _saveTheme();
  }

  void setMessageColor(Color color) {
    theme.value = theme.value.copyWith(messageColor: color);
    _saveTheme();
  }

  void setSenderMessageColor(Color color) {
    theme.value = theme.value.copyWith(senderMessageColor: color);
    _saveTheme();
  }

  void setAppBarColor(Color color) {
    theme.value = theme.value.copyWith(appBarColor: color);
    _saveTheme();
  }

  void setChatBarColor(Color color) {
    theme.value = theme.value.copyWith(chatBarColor: color);
    _saveTheme();
  }

  void setFontFamily(String fontFamily) {
    theme.value = theme.value.copyWith(fontFamily: fontFamily);
    _saveTheme();
  }

  void setFontSize(double fontSize) {
    theme.value = theme.value.copyWith(fontSize: fontSize);
    _saveTheme();
  }

  void applyPreset(AppThemeModel preset) {
    theme.value = preset;
    _saveTheme();
  }

  void resetToDefault() {
    theme.value = const AppThemeModel();
    _saveTheme();
  }
}
