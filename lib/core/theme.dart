import 'package:flutter/material.dart';

const primary = Color(0xFF6657E8);
const accent = Color(0xFFE9E3FF);
const ink = Color(0xFF202124);
const muted = Color(0xFF777780);

final appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
      seedColor: primary, primary: primary, surface: Colors.white),
  scaffoldBackgroundColor: const Color(0xFFF7F7F5),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
  ),
);
