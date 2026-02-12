import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zapzap/core/providers/core_providers.dart';
import 'package:zapzap/core/theme/theme_provider.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_layout_screen.dart';
import 'package:zapzap/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPrefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPrefs),
      ],
      child: const ZapZapApp(),
    ),
  );
}

class ZapZapApp extends ConsumerWidget {
  const ZapZapApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(themeProvider);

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
