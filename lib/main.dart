import 'package:flutter/material.dart';
import 'package:zapzap/models/app_theme_model.dart';
import 'package:zapzap/services/theme_service.dart';
import 'package:zapzap/views/screens/mobile_layout_screen.dart';
import 'package:zapzap/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ZapZapApp());
}

class ZapZapApp extends StatelessWidget {
  const ZapZapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppThemeModel>(
      valueListenable: ThemeService.instance.theme,
      builder: (context, appTheme, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ZapZap',
          theme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: appTheme.backgroundColor,
            appBarTheme: AppBarTheme(backgroundColor: appTheme.appBarColor),
            colorScheme: ColorScheme.dark(
              primary: appTheme.primaryColor,
              secondary: appTheme.primaryColor,
            ),
            textTheme: _scaleTextTheme(
              ThemeData.dark().textTheme,
              appTheme.fontFamily,
              appTheme.fontSize / 14.0,
            ),
            floatingActionButtonTheme: FloatingActionButtonThemeData(
              backgroundColor: appTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
          ),
          onGenerateRoute: generateRoute,
          home: const MobileLayoutScreen(),
        );
      },
    );
  }
}

TextTheme _scaleTextTheme(TextTheme base, String fontFamily, double factor) {
  TextStyle scale(TextStyle? style) {
    if (style == null) return TextStyle(fontFamily: fontFamily);
    return style.copyWith(
      fontFamily: fontFamily,
      fontSize: style.fontSize != null ? style.fontSize! * factor : null,
    );
  }

  return TextTheme(
    displayLarge: scale(base.displayLarge),
    displayMedium: scale(base.displayMedium),
    displaySmall: scale(base.displaySmall),
    headlineLarge: scale(base.headlineLarge),
    headlineMedium: scale(base.headlineMedium),
    headlineSmall: scale(base.headlineSmall),
    titleLarge: scale(base.titleLarge),
    titleMedium: scale(base.titleMedium),
    titleSmall: scale(base.titleSmall),
    bodyLarge: scale(base.bodyLarge),
    bodyMedium: scale(base.bodyMedium),
    bodySmall: scale(base.bodySmall),
    labelLarge: scale(base.labelLarge),
    labelMedium: scale(base.labelMedium),
    labelSmall: scale(base.labelSmall),
  );
}
