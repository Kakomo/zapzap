import 'dart:convert';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zapzap/models/app_theme_model.dart';

class ThemeController extends ChangeNotifier {
  static const _key = 'app_theme';

  AppThemeModel _theme = const AppThemeModel();
  AppThemeModel get theme => _theme;

  ThemeController() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeJson = prefs.getString(_key);
    if (themeJson != null) {
      final map = jsonDecode(themeJson) as Map<String, dynamic>;
      _theme = AppThemeModel.fromMap(map);
      notifyListeners();
    }
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_theme.toMap()));
  }

  void setPrimaryColor(Color color) {
    _theme = _theme.copyWith(primaryColor: color);
    notifyListeners();
    _saveTheme();
  }

  void setBackgroundColor(Color color) {
    _theme = _theme.copyWith(backgroundColor: color);
    notifyListeners();
    _saveTheme();
  }

  void setMessageColor(Color color) {
    _theme = _theme.copyWith(messageColor: color);
    notifyListeners();
    _saveTheme();
  }

  void setSenderMessageColor(Color color) {
    _theme = _theme.copyWith(senderMessageColor: color);
    notifyListeners();
    _saveTheme();
  }

  void setAppBarColor(Color color) {
    _theme = _theme.copyWith(appBarColor: color);
    notifyListeners();
    _saveTheme();
  }

  void setChatBarColor(Color color) {
    _theme = _theme.copyWith(chatBarColor: color);
    notifyListeners();
    _saveTheme();
  }

  void setFontFamily(String fontFamily) {
    _theme = _theme.copyWith(fontFamily: fontFamily);
    notifyListeners();
    _saveTheme();
  }

  void setFontSize(double fontSize) {
    _theme = _theme.copyWith(fontSize: fontSize);
    notifyListeners();
    _saveTheme();
  }

  void applyPreset(AppThemeModel preset) {
    _theme = preset;
    notifyListeners();
    _saveTheme();
  }

  void resetToDefault() {
    _theme = const AppThemeModel();
    notifyListeners();
    _saveTheme();
  }
}
