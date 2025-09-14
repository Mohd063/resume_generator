// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Keys stored in Hive box 'settings'
const String hiveBoxName = 'settings';
const String keyFontSize = 'fontSize';
const String keyFontColor = 'fontColor';
const String keyBackgroundColor = 'backgroundColor';

class ResumeTheme {
  final double fontSize;
  final Color fontColor;
  final Color backgroundColor;

  ResumeTheme({
    required this.fontSize,
    required this.fontColor,
    required this.backgroundColor,
  });

  ResumeTheme copyWith({
    double? fontSize,
    Color? fontColor,
    Color? backgroundColor,
  }) {
    return ResumeTheme(
      fontSize: fontSize ?? this.fontSize,
      fontColor: fontColor ?? this.fontColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
    );
  }
}

class ThemeNotifier extends StateNotifier<ResumeTheme> {
  ThemeNotifier() : super(ResumeTheme(fontSize: 16.0, fontColor: Colors.black, backgroundColor: Colors.white)) {
    _loadFromHive();
  }

  Future<void> _loadFromHive() async {
    await Hive.initFlutter(); // Extra safe if called elsewhere; no-op if already initialized
    final box = await Hive.openBox(hiveBoxName);
    final fontSize = box.get(keyFontSize, defaultValue: 16.0) as double;
    final fontColorValue = box.get(keyFontColor, defaultValue: Colors.black.value) as int;
    final bgColorValue = box.get(keyBackgroundColor, defaultValue: Colors.white.value) as int;

    state = state.copyWith(
      fontSize: fontSize,
      fontColor: Color(fontColorValue),
      backgroundColor: Color(bgColorValue),
    );
  }

  Future<void> setFontSize(double newSize) async {
    state = state.copyWith(fontSize: newSize);
    final box = await Hive.openBox(hiveBoxName);
    await box.put(keyFontSize, newSize);
  }

  Future<void> setFontColor(Color color) async {
    state = state.copyWith(fontColor: color);
    final box = await Hive.openBox(hiveBoxName);
    await box.put(keyFontColor, color.value);
  }

  Future<void> setBackgroundColor(Color color) async {
    state = state.copyWith(backgroundColor: color);
    final box = await Hive.openBox(hiveBoxName);
    await box.put(keyBackgroundColor, color.value);
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ResumeTheme>((ref) {
  return ThemeNotifier();
});