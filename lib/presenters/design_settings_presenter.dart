import 'dart:ui';

import 'package:zapzap/contracts/design_settings_contract.dart';
import 'package:zapzap/core/theme/app_theme_model.dart';
import 'package:zapzap/services/theme_service.dart';

class DesignSettingsPresenter {
  final DesignSettingsViewContract _view;
  final ThemeService _service = ThemeService.instance;

  DesignSettingsPresenter(this._view) {
    _service.theme.addListener(_onThemeChanged);
  }

  void loadTheme() {
    _view.showTheme(_service.theme.value);
  }

  void _onThemeChanged() {
    _view.showTheme(_service.theme.value);
  }

  void setPrimaryColor(Color color) => _service.setPrimaryColor(color);
  void setBackgroundColor(Color color) => _service.setBackgroundColor(color);
  void setMessageColor(Color color) => _service.setMessageColor(color);
  void setSenderMessageColor(Color color) => _service.setSenderMessageColor(color);
  void setAppBarColor(Color color) => _service.setAppBarColor(color);
  void setChatBarColor(Color color) => _service.setChatBarColor(color);
  void setFontFamily(String fontFamily) => _service.setFontFamily(fontFamily);
  void setFontSize(double fontSize) => _service.setFontSize(fontSize);
  void applyPreset(AppThemeModel preset) => _service.applyPreset(preset);
  void resetToDefault() => _service.resetToDefault();

  void dispose() {
    _service.theme.removeListener(_onThemeChanged);
  }
}
