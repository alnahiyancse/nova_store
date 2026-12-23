import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

bool get implSupportsFontDiskStorage => true;

Future<String> implSaveFontBytes(String fileName, Uint8List bytes) async {
  final docs = await getApplicationDocumentsDirectory();
  final dir = Directory(p.join(docs.path, 'nova_custom_fonts'));
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }
  final target = File(p.join(dir.path, fileName));
  await target.writeAsBytes(bytes, flush: true);
  return target.path;
}

Future<Uint8List?> implReadFontBytes(String path) async {
  final file = File(path);
  if (!await file.exists()) return null;
  return file.readAsBytes();
}

Future<void> implDeleteFontFile(String path) async {
  final file = File(path);
  if (await file.exists()) {
    try {
      await file.delete();
    } catch (_) {}
  }
}
