import 'dart:typed_data';

import 'font_storage_stub.dart'
    if (dart.library.io) 'font_storage_io.dart'
    if (dart.library.js_interop) 'font_storage_web.dart';

/// Platform-safe storage for user-imported `.ttf` / `.otf` font files.
abstract class FontFileStorage {
  static bool get supportsDiskStorage => implSupportsFontDiskStorage;
  static Future<String> saveFontBytes(String fileName, Uint8List bytes) =>
      implSaveFontBytes(fileName, bytes);
  static Future<Uint8List?> readFontBytes(String path) =>
      implReadFontBytes(path);
  static Future<void> deleteFontFile(String path) => implDeleteFontFile(path);
}
