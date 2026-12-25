import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/ai_service.dart';
import 'result_screen.dart';

const styles = ['Modern', 'Minimalist', 'Luxury', 'Industrial', 'Futuristic',
  'Scandinavian', 'Vintage', 'Contemporary'];

class DesignScreen extends StatefulWidget {
  final String room;
  const DesignScreen({super.key, required this.room});
  @override
  State<DesignScreen> createState() => _DesignState();
}

class _DesignState extends State<DesignScreen> {
  Uint8List? photo;
  String style = 'Modern';
  bool busy = false;
  final extra = TextEditingController();

  Future<void> pick(ImageSource source) async {
    // The API needs input images smaller than 512x512
    final file = await ImagePicker().pickImage(
        source: source, maxWidth: 511, maxHeight: 511, imageQuality: 90);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (mounted) setState(() => photo = bytes);
  }

  Future<void> generate() async {
    setState(() => busy = true);
    try {
      final result = await redesign(
          photo!,
          'Redesign this exact room as a $style ${widget.room}. '
          'Keep the walls, doors, windows, floor layout, camera angle and '
          'proportions unchanged. Photorealistic. ${extra.text}');
      if (!mounted) return;
      await Navigator.push(context, MaterialPageRoute(
          builder: (_) => ResultScreen(before: photo!, after: result)));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  void dispose() {
    extra.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.room)),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          if (photo != null) Image.memory(photo!, height: 240),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            TextButton.icon(
                onPressed: busy ? null : () => pick(ImageSource.camera),
                icon: const Icon(Icons.photo_camera),
                label: Text(photo == null ? 'Take photo' : 'Retake')),
            TextButton.icon(
                onPressed: busy ? null : () => pick(ImageSource.gallery),
                icon: const Icon(Icons.image),
                label: const Text('Gallery')),
          ]),
          Wrap(spacing: 8, children: [
            for (final s in styles)
              ChoiceChip(
                  label: Text(s),
                  selected: s == style,
                  onSelected: (_) => setState(() => style = s)),
          ]),
          const SizedBox(height: 16),
          TextField(
              controller: extra,
              maxLines: 3,
              decoration: const InputDecoration(
                  labelText: 'Custom instructions (optional)',
                  border: OutlineInputBorder())),
          const SizedBox(height: 16),
          if (busy) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            Text('AI is redesigning your ${widget.room}...',
                textAlign: TextAlign.center),
          ] else
            FilledButton(
                onPressed: photo == null ? null : generate,
                child: const Text('Generate design')),
        ]),
      );
}
