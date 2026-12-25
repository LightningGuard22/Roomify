import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const steps = [
    (Icons.photo_camera, 'Capture your room'),
    (Icons.edit_note, 'Describe your dream design'),
    (Icons.auto_awesome, 'See your renovated room'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                const Text('Your room, redesigned',
                    style:
                        TextStyle(fontSize: 32, fontWeight: FontWeight.w700)),
                const SizedBox(height: 32),
                for (final (icon, label) in steps)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    leading: CircleAvatar(
                        backgroundColor: accent,
                        child: Icon(icon, color: primary)),
                    title: Text(label),
                  ),
                const Spacer(),
                FilledButton(
                  onPressed: () => Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => const MainShell())),
                  child: const Text('Get started'),
                ),
              ],
            ),
          ),
        ),
      );
}
