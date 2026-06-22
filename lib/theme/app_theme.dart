import 'package:flutter/material.dart';

class AppTheme {
  // A warm amber-gold seed — gives the app a reflective, literary mood.
  static const Color _seed = Color(0xFFB5860D);

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: _seed,
    scaffoldBackgroundColor: const Color(0xFFFBF8F1),
    pageTransitionsTheme: _smoothTransitions,
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorSchemeSeed: _seed,
    scaffoldBackgroundColor: const Color(0xFF151410),
    pageTransitionsTheme: _smoothTransitions,
  );

  static const PageTransitionsTheme _smoothTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: _FadeSlideTransitionsBuilder(),
      TargetPlatform.iOS: _FadeSlideTransitionsBuilder(),
      TargetPlatform.macOS: _FadeSlideTransitionsBuilder(),
      TargetPlatform.windows: _FadeSlideTransitionsBuilder(),
      TargetPlatform.linux: _FadeSlideTransitionsBuilder(),
    },
  );
}

class _FadeSlideTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeSlideTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved =
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}
