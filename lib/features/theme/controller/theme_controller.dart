import 'dart:convert';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zapzap/features/theme/models/app_theme_model.dart';

final themeControllerProvider =
    StateNotifierProvider<ThemeController, AppThemeModel>(
  (ref) => ThemeController(),
);

class ThemeController extends StateNotifier<AppThemeModel> {
  static const _key = 'app_theme';

  ThemeController() : super(const AppThemeModel()) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeJson = prefs.getString(_key);
    if (themeJson != null) {
      final map = jsonDecode(themeJson) as Map<String, dynamic>;
      state = AppThemeModel.fromMap(map);
    }
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(state.toMap()));
  }

  void setPrimaryColor(Color color) {
    state = state.copyWith(primaryColor: color);
    _saveTheme();
  }

  void setBackgroundColor(Color color) {
    state = state.copyWith(backgroundColor: color);
    _saveTheme();
  }

  void setMessageColor(Color color) {
    state = state.copyWith(messageColor: color);
    _saveTheme();
  }

  void setSenderMessageColor(Color color) {
    state = state.copyWith(senderMessageColor: color);
    _saveTheme();
  }

  void setAppBarColor(Color color) {
    state = state.copyWith(appBarColor: color);
    _saveTheme();
  }

  void setChatBarColor(Color color) {
    state = state.copyWith(chatBarColor: color);
    _saveTheme();
  }

  void setFontFamily(String fontFamily) {
    state = state.copyWith(fontFamily: fontFamily);
    _saveTheme();
  }

  void setFontSize(double fontSize) {
    state = state.copyWith(fontSize: fontSize);
    _saveTheme();
  }

  void applyPreset(AppThemeModel preset) {
    state = preset;
    _saveTheme();
  }

  void resetToDefault() {
    state = const AppThemeModel();
    _saveTheme();
  }
}
