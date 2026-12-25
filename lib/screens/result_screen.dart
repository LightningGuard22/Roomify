import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../services/storage.dart';

class ResultScreen extends StatefulWidget {
  final Uint8List before, after;
  const ResultScreen({super.key, required this.before, required this.after});
  @override
  State<ResultScreen> createState() => _ResultState();
}

class _ResultState extends State<ResultScreen> {
  double split = 0.5;
  bool saved = false;

  Widget picture(Uint8List bytes) =>
      Positioned.fill(child: Image.memory(bytes, fit: BoxFit.cover));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Before and after')),
        body: Column(children: [
          Expanded(
            child: InteractiveViewer(
              child: Stack(children: [
                picture(widget.after),
                Positioned.fill(
                  child: ClipRect(
                    clipper: _Left(split),
                    child: Image.memory(widget.before, fit: BoxFit.cover),
                  ),
                ),
              ]),
            ),
          ),
          Slider(value: split, onChanged: (v) => setState(() => split = v)),
          Wrap(spacing: 8, children: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Try another')),
            TextButton(
                onPressed: saved
                    ? null
                    : () async {
                        await saveDesign(widget.before, widget.after);
                        if (mounted) setState(() => saved = true);
                      },
                child: Text(saved ? 'Saved' : 'Save')),
            TextButton(
                onPressed: () => SharePlus.instance.share(ShareParams(files: [
                      XFile.fromData(widget.after, mimeType: 'image/png')
                    ], fileNameOverrides: ['roomify.png'])),
                child: const Text('Share')),
          ]),
          const SizedBox(height: 24),
        ]),
      );
}

class _Left extends CustomClipper<Rect> {
  final double part;
  _Left(this.part);
  @override
  Rect getClip(Size s) => Rect.fromLTWH(0, 0, s.width * part, s.height);
  @override
  bool shouldReclip(_Left old) => old.part != part;
}
