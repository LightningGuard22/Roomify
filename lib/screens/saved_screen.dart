import 'dart:io';
import 'package:flutter/material.dart';
import '../services/storage.dart';
import 'result_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});
  @override
  State<SavedScreen> createState() => _SavedState();
}

class _SavedState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) => FutureBuilder(
        future: savedDesigns(),
        builder: (context, snap) {
          final items = snap.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('No saved designs yet'));
          }
          return ListView(children: [
            for (final path in items)
              ListTile(
                leading: Image.file(File('$path.after'), width: 72),
                title: const Text('Saved design'),
                onTap: () async {
                  final before = await File('$path.before').readAsBytes();
                  final after = await File('$path.after').readAsBytes();
                  if (!context.mounted) return;
                  Navigator.push(context, MaterialPageRoute(
                      builder: (_) =>
                          ResultScreen(before: before, after: after)));
                },
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await File('$path.before').delete();
                    await File('$path.after').delete();
                    if (mounted) setState(() {});
                  },
                ),
              ),
          ]);
        },
      );
}
