import 'package:flutter/material.dart';
import '../core/data.dart';
import '../core/theme.dart';
import 'design_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onStart;
  const HomeScreen({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: ListView(padding: const EdgeInsets.all(20), children: [
          const Text('Welcome to Roomify',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
                color: accent, borderRadius: BorderRadius.circular(24)),
            child: Column(children: [
              const Icon(Icons.chair_rounded, size: 64, color: primary),
              const SizedBox(height: 12),
              const Text('Turn a photo of your room into a new design'),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: onStart, child: const Text('Start designing')),
            ]),
          ),
        ]),
      );
}

class CategoryList extends StatefulWidget {
  const CategoryList({super.key});

  @override
  State<CategoryList> createState() => _CategoryState();
}

class _CategoryState extends State<CategoryList> {
  String? selected;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (name, info, icon) in categories)
            Card(
              color: selected == name ? accent : Colors.white,
              child: ListTile(
                leading: Icon(icon, color: primary),
                title: Text(name),
                subtitle: Text(info, style: const TextStyle(color: muted)),
                trailing: selected == name ? const Icon(Icons.check) : null,
                onTap: () {
                  setState(() => selected = name);
                  Navigator.push(context, MaterialPageRoute(
                      builder: (_) => DesignScreen(room: name)));
                },
              ),
            ),
        ],
      );
}
