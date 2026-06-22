import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => const RandomQuoteApp(),
  ),
);

class RandomQuoteApp extends StatefulWidget {
  const RandomQuoteApp({super.key});

  @override
  State<RandomQuoteApp> createState() => _RandomQuoteAppState();
}

class _RandomQuoteAppState extends State<RandomQuoteApp> {
  final ThemeController _theme = ThemeController.instance;

  @override
  void initState() {
    super.initState();
    _theme.init();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _theme,
      builder: (context, _) => MaterialApp(
        title: 'Daily Quotes',
        debugShowCheckedModeBanner: false,

        
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,

        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _theme.themeMode,

        home: const SplashScreen(),
      ),
    );
  }
}