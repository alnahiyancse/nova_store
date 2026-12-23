import 'dart:typed_data';

bool get implSupportsFontDiskStorage => false;
Future<String> implSaveFontBytes(String fileName, Uint8List bytes) async =>
    'web://$fileName';
Future<Uint8List?> implReadFontBytes(String path) async => null;
Future<void> implDeleteFontFile(String path) async {}
