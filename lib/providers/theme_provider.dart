import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ThemeModeType {
  light,
  dark,
  system,
}

class ThemeNotifier extends StateNotifier<ThemeData> {
  ThemeNotifier() : super(_lightTheme) {
    // 初始化时可以从本地存储读取主题设置
  }

  static final _lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFFF6B81),
    scaffoldBackgroundColor: Colors.grey.shade50,
    cardColor: Colors.white,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF333333)),
      bodyMedium: TextStyle(color: Color(0xFF666666)),
      bodySmall: TextStyle(color: Color(0xFF999999)),
    ),
    colorScheme: ColorScheme.light(
      primary: Color(0xFFFF6B81),
      secondary: Color(0xFF6B93FF),
      surface: Colors.white,
      background: Colors.grey.shade50,
      error: Color(0xFFE53935),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Color(0xFF333333),
      onBackground: Color(0xFF333333),
      onError: Colors.white,
    ),
  );

  static final _darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Color(0xFFFF6B81),
    scaffoldBackgroundColor: Color(0xFF1E1E1E),
    cardColor: Color(0xFF2D2D2D),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.grey.shade300),
      bodySmall: TextStyle(color: Colors.grey.shade500),
    ),
    colorScheme: ColorScheme.dark(
      primary: Color(0xFFFF6B81),
      secondary: Color(0xFF6B93FF),
      surface: Color(0xFF2D2D2D),
      background: Color(0xFF1E1E1E),
      error: Color(0xFFEF5350),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Colors.white,
      onBackground: Colors.grey.shade300,
      onError: Colors.white,
    ),
  );

  void setTheme(ThemeModeType mode) {
    switch (mode) {
      case ThemeModeType.light:
        state = _lightTheme;
        break;
      case ThemeModeType.dark:
        state = _darkTheme;
        break;
      case ThemeModeType.system:
        // 这里可以实现跟随系统主题
        state = _lightTheme; // 暂时默认浅色
        break;
    }
  }

  bool get isDarkMode {
    return state.brightness == Brightness.dark;
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeData>((ref) {
  return ThemeNotifier();
});
