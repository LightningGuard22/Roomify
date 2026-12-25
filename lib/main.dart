import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const RoomifyApp());

class RoomifyApp extends StatelessWidget {
  const RoomifyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'ROOMIFY AI',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const SplashScreen(),
      );
}
