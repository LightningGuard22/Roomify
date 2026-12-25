import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';

Future<Directory> _folder() async {
  final base = await getApplicationDocumentsDirectory();
  return Directory('${base.path}/designs').create(recursive: true);
}

Future<void> saveDesign(Uint8List before, Uint8List after) async {
  final path = '${(await _folder()).path}/${DateTime.now().millisecondsSinceEpoch}';
  await File('$path.before').writeAsBytes(before);
  await File('$path.after').writeAsBytes(after);
}

/// Saved designs as path without extension, newest first.
Future<List<String>> savedDesigns() async => (await _folder())
    .listSync()
    .map((f) => f.path)
    .where((p) => p.endsWith('.after'))
    .map((p) => p.substring(0, p.length - 6))
    .toList()
  ..sort((a, b) => b.compareTo(a));
