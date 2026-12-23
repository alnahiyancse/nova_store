import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_logger.dart';
import 'font_storage.dart';
import 'theme_provider.dart';

/// Metadata for a built-in selectable font family.
class BuiltInFontSpec {
  const BuiltInFontSpec({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.supportedWeights,
  });

  final String id;
  final String label;
  final String subtitle;
  final List<FontWeight> supportedWeights;
}

/// Persisted metadata for a user-imported `.ttf` or `.otf` font file.
class ImportedFont {
  const ImportedFont({
    required this.id,
    required this.label,
    required this.familyName,
    required this.fileName,
    required this.extension,
    required this.contentHash,
    required this.sizeBytes,
    required this.addedAt,
    this.filePath,
    this.bytesBase64,
    this.supportedWeights = const [FontWeight.w400],
  });

  final String id;
  final String label;
  final String familyName;
  final String fileName;
  final String extension; // 'ttf' or 'otf'
  final String contentHash;
  final int sizeBytes;
  final int addedAt;
  final String? filePath;

  /// Optional base64 bytes persisted on Web/Chrome where disk storage is unavailable.
  final String? bytesBase64;
  final List<FontWeight> supportedWeights;

  ImportedFont copyWith({String? label}) => ImportedFont(
        id: id,
        label: label ?? this.label,
        familyName: familyName,
        fileName: fileName,
        extension: extension,
        contentHash: contentHash,
        sizeBytes: sizeBytes,
        addedAt: addedAt,
        filePath: filePath,
        bytesBase64: bytesBase64,
        supportedWeights: supportedWeights,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'familyName': familyName,
        'fileName': fileName,
        'extension': extension,
        'contentHash': contentHash,
        'sizeBytes': sizeBytes,
        'addedAt': addedAt,
        'filePath': filePath,
        'bytesBase64': bytesBase64,
      };

  factory ImportedFont.fromJson(Map<String, dynamic> map) => ImportedFont(
        id: (map['id'] ?? '') as String,
        label: (map['label'] ?? 'Custom Font') as String,
        familyName: (map['familyName'] ?? '') as String,
        fileName: (map['fileName'] ?? '') as String,
        extension: (map['extension'] ?? 'ttf') as String,
        contentHash: (map['contentHash'] ?? '') as String,
        sizeBytes: (map['sizeBytes'] as num?)?.toInt() ?? 0,
        addedAt: (map['addedAt'] as num?)?.toInt() ?? 0,
        filePath: map['filePath'] as String?,
        bytesBase64: map['bytesBase64'] as String?,
      );
}

/// Global typography customization controls.
class FontCustomization {
  const FontCustomization({
    this.sizeScale = 1.0,
    this.headingScale = 1.0,
    this.bodyScale = 1.0,
    this.letterSpacing = 0.0,
    this.baseWeightValue = 400,
  });

  final double sizeScale;
  final double headingScale;
  final double bodyScale;
  final double letterSpacing;
  final int baseWeightValue;

  FontWeight get baseWeight => weightFromValue(baseWeightValue);

  FontCustomization copyWith({
    double? sizeScale,
    double? headingScale,
    double? bodyScale,
    double? letterSpacing,
    int? baseWeightValue,
  }) =>
      FontCustomization(
        sizeScale: (sizeScale ?? this.sizeScale).clamp(0.85, 1.30),
        headingScale: (headingScale ?? this.headingScale).clamp(0.85, 1.35),
        bodyScale: (bodyScale ?? this.bodyScale).clamp(0.85, 1.30),
        letterSpacing: (letterSpacing ?? this.letterSpacing).clamp(-0.5, 2.0),
        baseWeightValue: baseWeightValue ?? this.baseWeightValue,
      );

  Map<String, dynamic> toJson() => {
        'sizeScale': sizeScale,
        'headingScale': headingScale,
        'bodyScale': bodyScale,
        'letterSpacing': letterSpacing,
        'baseWeightValue': baseWeightValue,
      };

  factory FontCustomization.fromJson(Map<String, dynamic> map) =>
      FontCustomization(
        sizeScale: ((map['sizeScale'] as num?)?.toDouble() ?? 1.0)
            .clamp(0.85, 1.30),
        headingScale: ((map['headingScale'] as num?)?.toDouble() ?? 1.0)
            .clamp(0.85, 1.35),
        bodyScale:
            ((map['bodyScale'] as num?)?.toDouble() ?? 1.0).clamp(0.85, 1.30),
        letterSpacing: ((map['letterSpacing'] as num?)?.toDouble() ?? 0.0)
            .clamp(-0.5, 2.0),
        baseWeightValue: (map['baseWeightValue'] as num?)?.toInt() ?? 400,
      );

  static FontWeight weightFromValue(int value) {
    return FontWeight.values.firstWhere(
      (w) => w.value == value,
      orElse: () => FontWeight.w400,
    );
  }

  static String weightLabel(FontWeight w) => switch (w.value) {
        100 => 'Thin',
        200 => 'Extra Light',
        300 => 'Light',
        400 => 'Regular',
        500 => 'Medium',
        600 => 'Semi Bold',
        700 => 'Bold',
        800 => 'Extra Bold',
        900 => 'Black',
        _ => 'Regular',
      };
}

class FontState {
  const FontState({
    this.selectedFontId = FontManager.defaultFontId,
    this.importedFonts = const [],
    this.customization = const FontCustomization(),
    this.loadedCustomFamilies = const {},
  });

  final String selectedFontId;
  final List<ImportedFont> importedFonts;
  final FontCustomization customization;
  final Set<String> loadedCustomFamilies;

  FontState copyWith({
    String? selectedFontId,
    List<ImportedFont>? importedFonts,
    FontCustomization? customization,
    Set<String>? loadedCustomFamilies,
  }) =>
      FontState(
        selectedFontId: selectedFontId ?? this.selectedFontId,
        importedFonts: importedFonts ?? this.importedFonts,
        customization: customization ?? this.customization,
        loadedCustomFamilies:
            loadedCustomFamilies ?? this.loadedCustomFamilies,
      );

  /// Weights actually supported by the currently selected font.
  List<FontWeight> get activeSupportedWeights =>
      FontManager.supportedWeightsFor(selectedFontId, importedFonts);

  String get activeDisplayName =>
      FontManager.displayNameFor(selectedFontId, importedFonts);
}

/// Result returned when attempting to import a custom font file.
class FontImportResult {
  const FontImportResult({
    required this.success,
    this.font,
    this.error,
  });

  final bool success;
  final ImportedFont? font;
  final String? error;
}

/// Centralized font registry, validator, dynamic `FontLoader` cache, and
/// `TextTheme` builder for Nova Store.
class FontManager {
  FontManager._();

  static const String defaultFontId = 'inter';

  static const _allNineWeights = [
    FontWeight.w100,
    FontWeight.w200,
    FontWeight.w300,
    FontWeight.w400,
    FontWeight.w500,
    FontWeight.w600,
    FontWeight.w700,
    FontWeight.w800,
    FontWeight.w900,
  ];

  static const List<BuiltInFontSpec> builtInFonts = [
    BuiltInFontSpec(
      id: 'inter',
      label: 'Inter',
      subtitle: 'Crisp UI standard with tall x-height',
      supportedWeights: _allNineWeights,
    ),
    BuiltInFontSpec(
      id: 'roboto',
      label: 'Roboto',
      subtitle: 'Clean Android Material default',
      supportedWeights: [
        FontWeight.w100,
        FontWeight.w300,
        FontWeight.w400,
        FontWeight.w500,
        FontWeight.w700,
        FontWeight.w900,
      ],
    ),
    BuiltInFontSpec(
      id: 'poppins',
      label: 'Poppins',
      subtitle: 'Geometric modern rounded sans',
      supportedWeights: _allNineWeights,
    ),
    BuiltInFontSpec(
      id: 'nunito',
      label: 'Nunito',
      subtitle: 'Friendly balanced humanist sans',
      supportedWeights: [
        FontWeight.w200,
        FontWeight.w300,
        FontWeight.w400,
        FontWeight.w500,
        FontWeight.w600,
        FontWeight.w700,
        FontWeight.w800,
        FontWeight.w900,
      ],
    ),
    BuiltInFontSpec(
      id: 'plus_jakarta_sans',
      label: 'Plus Jakarta Sans',
      subtitle: 'Refined editorial storefront typography',
      supportedWeights: [
        FontWeight.w200,
        FontWeight.w300,
        FontWeight.w400,
        FontWeight.w500,
        FontWeight.w600,
        FontWeight.w700,
        FontWeight.w800,
      ],
    ),
    BuiltInFontSpec(
      id: 'outfit',
      label: 'Outfit',
      subtitle: 'Sleek geometric display typeface',
      supportedWeights: _allNineWeights,
    ),
    BuiltInFontSpec(
      id: 'manrope',
      label: 'Manrope',
      subtitle: 'Semi-geometric modern clarity',
      supportedWeights: [
        FontWeight.w200,
        FontWeight.w300,
        FontWeight.w400,
        FontWeight.w500,
        FontWeight.w600,
        FontWeight.w700,
        FontWeight.w800,
      ],
    ),
  ];

  static final Set<String> _registeredFamilies = {};

  /// Validates that [bytes] actually represent a TrueType (`.ttf`) or
  /// OpenType (`.otf`) SFNT font file using header magic bytes.
  static bool isValidFontBytes(Uint8List bytes) {
    if (bytes.length < 12) return false;
    final b0 = bytes[0];
    final b1 = bytes[1];
    final b2 = bytes[2];
    final b3 = bytes[3];

    // TrueType 1.0: 0x00 0x01 0x00 0x00
    final isTtf = b0 == 0x00 && b1 == 0x01 && b2 == 0x00 && b3 == 0x00;
    // OpenType CFF: 'OTTO' (0x4F 0x54 0x54 0x4F)
    final isOtf = b0 == 0x4F && b1 == 0x54 && b2 == 0x54 && b3 == 0x4F;
    // Apple TrueType: 'true' (0x74 0x72 0x75 0x65)
    final isTrue = b0 == 0x74 && b1 == 0x72 && b2 == 0x75 && b3 == 0x65;
    // TrueType Collection: 'ttcf'
    final isTtc = b0 == 0x74 && b1 == 0x74 && b2 == 0x63 && b3 == 0x66;

    return isTtf || isOtf || isTrue || isTtc;
  }

  /// Dynamically registers raw font bytes under [familyName] using Flutter's
  /// [FontLoader]. Safe to call repeatedly — cached families are skipped.
  static Future<bool> registerCustomFont({
    required String familyName,
    required Uint8List bytes,
  }) async {
    if (_registeredFamilies.contains(familyName)) return true;
    if (!isValidFontBytes(bytes)) return false;
    try {
      final loader = FontLoader(familyName);
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
      await loader.load();
      _registeredFamilies.add(familyName);
      return true;
    } catch (e) {
      AppLogger.warn('FontManager', 'Failed to load font $familyName', e);
      return false;
    }
  }

  static List<FontWeight> supportedWeightsFor(
    String fontId,
    List<ImportedFont> imported,
  ) {
    for (final spec in builtInFonts) {
      if (spec.id == fontId) return spec.supportedWeights;
    }
    for (final custom in imported) {
      if (custom.id == fontId) return custom.supportedWeights;
    }
    return builtInFonts.first.supportedWeights;
  }

  static String displayNameFor(String fontId, List<ImportedFont> imported) {
    for (final spec in builtInFonts) {
      if (spec.id == fontId) return spec.label;
    }
    for (final custom in imported) {
      if (custom.id == fontId) return custom.label;
    }
    return 'Inter';
  }

  /// Resolves a [TextStyle] using a built-in Google Font family or an imported
  /// custom font family without throwing if a font fails to load.
  static TextStyle styleForFont({
    required String fontId,
    required List<ImportedFont> imported,
    TextStyle? base,
  }) {
    final style = base ?? const TextStyle();
    final custom = imported.where((f) => f.id == fontId).firstOrNull;
    if (custom != null) {
      return style.copyWith(fontFamily: custom.familyName);
    }
    try {
      return switch (fontId) {
        'roboto' => GoogleFonts.roboto(textStyle: style),
        'poppins' => GoogleFonts.poppins(textStyle: style),
        'nunito' => GoogleFonts.nunito(textStyle: style),
        'plus_jakarta_sans' => GoogleFonts.plusJakartaSans(textStyle: style),
        'outfit' => GoogleFonts.outfit(textStyle: style),
        'manrope' => GoogleFonts.manrope(textStyle: style),
        _ => GoogleFonts.inter(textStyle: style),
      };
    } catch (_) {
      return style;
    }
  }

  /// Applies the selected font family and typography customization globally
  /// onto [base] so every screen, card, dialog, sheet, and nav label updates.
  static TextTheme applyToTextTheme({
    required TextTheme base,
    required FontState state,
  }) {
    final c = state.customization;
    final supported = state.activeSupportedWeights;
    final snappedWeight = _snapToSupported(c.baseWeight, supported);

    TextTheme themed;
    final custom =
        state.importedFonts.where((f) => f.id == state.selectedFontId).firstOrNull;
    if (custom != null) {
      themed = base.apply(fontFamily: custom.familyName);
    } else {
      try {
        themed = switch (state.selectedFontId) {
          'roboto' => GoogleFonts.robotoTextTheme(base),
          'poppins' => GoogleFonts.poppinsTextTheme(base),
          'nunito' => GoogleFonts.nunitoTextTheme(base),
          'plus_jakarta_sans' => GoogleFonts.plusJakartaSansTextTheme(base),
          'outfit' => GoogleFonts.outfitTextTheme(base),
          'manrope' => GoogleFonts.manropeTextTheme(base),
          _ => GoogleFonts.interTextTheme(base),
        };
      } catch (_) {
        themed = base;
      }
    }

    TextStyle? scaleStyle(TextStyle? s, {required bool isHeading}) {
      if (s == null) return null;
      final baseSize = s.fontSize ?? 14.0;
      final groupScale = isHeading ? c.headingScale : c.bodyScale;
      final newSize = (baseSize * c.sizeScale * groupScale).clamp(10.0, 56.0);
      final targetWeight = isHeading
          ? _snapToSupported(
              FontWeight.values[(supported.isEmpty ? 6 : 6).clamp(0, 8)],
              supported,
            )
          : snappedWeight;
      return s.copyWith(
        fontSize: newSize,
        letterSpacing: (s.letterSpacing ?? 0.0) + c.letterSpacing,
        fontWeight: isHeading ? (s.fontWeight ?? targetWeight) : targetWeight,
      );
    }

    return themed.copyWith(
      displayLarge: scaleStyle(themed.displayLarge, isHeading: true),
      displayMedium: scaleStyle(themed.displayMedium, isHeading: true),
      displaySmall: scaleStyle(themed.displaySmall, isHeading: true),
      headlineLarge: scaleStyle(themed.headlineLarge, isHeading: true),
      headlineMedium: scaleStyle(themed.headlineMedium, isHeading: true),
      headlineSmall: scaleStyle(themed.headlineSmall, isHeading: true),
      titleLarge: scaleStyle(themed.titleLarge, isHeading: true),
      titleMedium: scaleStyle(themed.titleMedium, isHeading: true),
      titleSmall: scaleStyle(themed.titleSmall, isHeading: true),
      bodyLarge: scaleStyle(themed.bodyLarge, isHeading: false),
      bodyMedium: scaleStyle(themed.bodyMedium, isHeading: false),
      bodySmall: scaleStyle(themed.bodySmall, isHeading: false),
      labelLarge: scaleStyle(themed.labelLarge, isHeading: false),
      labelMedium: scaleStyle(themed.labelMedium, isHeading: false),
      labelSmall: scaleStyle(themed.labelSmall, isHeading: false),
    );
  }

  static FontWeight _snapToSupported(
    FontWeight desired,
    List<FontWeight> supported,
  ) {
    if (supported.isEmpty) return desired;
    if (supported.contains(desired)) return desired;
    var best = supported.first;
    var bestDiff = (best.value - desired.value).abs();
    for (final w in supported) {
      final diff = (w.value - desired.value).abs();
      if (diff < bestDiff) {
        best = w;
        bestDiff = diff;
      }
    }
    return best;
  }
}

class FontManagerNotifier extends Notifier<FontState> {
  static const _prefSelectedFont = 'nova_selected_font_id';
  static const _prefImportedFonts = 'nova_imported_fonts_json';
  static const _prefFontCustom = 'nova_font_customization_json';

  @override
  FontState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final selectedId =
        prefs.getString(_prefSelectedFont) ?? FontManager.defaultFontId;

    var imported = <ImportedFont>[];
    final rawImported = prefs.getString(_prefImportedFonts);
    if (rawImported != null && rawImported.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawImported) as List<dynamic>;
        imported = decoded
            .whereType<Map<String, dynamic>>()
            .map(ImportedFont.fromJson)
            .toList();
      } catch (e) {
        AppLogger.warn('FontManager', 'Failed to decode imported fonts', e);
      }
    }

    var customization = const FontCustomization();
    final rawCustom = prefs.getString(_prefFontCustom);
    if (rawCustom != null && rawCustom.isNotEmpty) {
      try {
        customization = FontCustomization.fromJson(
          jsonDecode(rawCustom) as Map<String, dynamic>,
        );
      } catch (_) {}
    }

    // Asynchronously load persisted custom fonts into Flutter's FontLoader.
    if (imported.isNotEmpty) {
      Future.microtask(() => _preloadImportedFonts(imported));
    }

    return FontState(
      selectedFontId: selectedId,
      importedFonts: imported,
      customization: customization,
    );
  }

  Future<void> _preloadImportedFonts(List<ImportedFont> fonts) async {
    final loaded = <String>{...state.loadedCustomFamilies};
    for (final font in fonts) {
      if (loaded.contains(font.familyName)) continue;
      Uint8List? bytes;
      if (font.filePath != null && FontFileStorage.supportsDiskStorage) {
        bytes = await FontFileStorage.readFontBytes(font.filePath!);
      } else if (font.bytesBase64 != null && font.bytesBase64!.isNotEmpty) {
        try {
          bytes = base64Decode(font.bytesBase64!);
        } catch (_) {}
      }
      if (bytes != null &&
          await FontManager.registerCustomFont(
            familyName: font.familyName,
            bytes: bytes,
          )) {
        loaded.add(font.familyName);
      }
    }
    if (loaded.length != state.loadedCustomFamilies.length) {
      state = state.copyWith(loadedCustomFamilies: loaded);
    }
  }

  Future<void> selectFont(String fontId) async {
    final supported =
        FontManager.supportedWeightsFor(fontId, state.importedFonts);
    final currentWeight = state.customization.baseWeight;
    final snapped = supported.contains(currentWeight)
        ? currentWeight.value
        : (supported.contains(FontWeight.w400) ? 400 : supported.first.value);

    final nextCustom =
        state.customization.copyWith(baseWeightValue: snapped);
    state = state.copyWith(
      selectedFontId: fontId,
      customization: nextCustom,
    );
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_prefSelectedFont, fontId);
    await prefs.setString(_prefFontCustom, jsonEncode(nextCustom.toJson()));
  }

  Future<FontImportResult> importFontFile() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['ttf', 'otf'],
      );
      if (files.isEmpty) {
        return const FontImportResult(success: false);
      }

      final picked = files.first;
      final fileName = picked.name;
      final dot = fileName.lastIndexOf('.');
      final ext = dot >= 0 ? fileName.substring(dot + 1).toLowerCase() : '';
      if (ext != 'ttf' && ext != 'otf') {
        return const FontImportResult(
          success: false,
          error: 'Only .ttf and .otf font files are supported.',
        );
      }

      Uint8List? bytes;
      try {
        bytes = await picked.readAsBytes();
      } catch (_) {
        bytes = null;
      }
      if ((bytes == null || bytes.isEmpty) &&
          picked.path != null &&
          FontFileStorage.supportsDiskStorage) {
        bytes = await FontFileStorage.readFontBytes(picked.path!);
      }
      if (bytes == null || bytes.isEmpty) {
        return const FontImportResult(
          success: false,
          error: 'Could not read the selected font file.',
        );
      }

      if (!FontManager.isValidFontBytes(bytes)) {
        return const FontImportResult(
          success: false,
          error: 'Invalid or corrupted font file header.',
        );
      }

      final hash = sha256.convert(bytes).toString();
      final duplicate =
          state.importedFonts.where((f) => f.contentHash == hash).firstOrNull;
      if (duplicate != null) {
        return FontImportResult(
          success: false,
          error: 'This font is already imported as "${duplicate.label}".',
        );
      }

      final cleanLabel =
          (dot > 0 ? fileName.substring(0, dot) : fileName)
              .replaceAll(RegExp(r'[_-]+'), ' ')
              .trim();
      final id = 'custom-${hash.substring(0, 10)}';
      final familyName = 'NovaCustom_${hash.substring(0, 8)}';

      final loaded = await FontManager.registerCustomFont(
        familyName: familyName,
        bytes: bytes,
      );
      if (!loaded) {
        return const FontImportResult(
          success: false,
          error: 'Flutter could not parse this font file.',
        );
      }

      String? savedPath;
      String? bytesBase64;
      if (FontFileStorage.supportsDiskStorage) {
        savedPath =
            await FontFileStorage.saveFontBytes('${id}_$fileName', bytes);
      } else if (bytes.length <= 1500000) {
        // Persist smaller fonts on Chrome via SharedPreferences (localStorage).
        bytesBase64 = base64Encode(bytes);
      }

      final entry = ImportedFont(
        id: id,
        label: cleanLabel.isEmpty ? 'Custom Font' : cleanLabel,
        familyName: familyName,
        fileName: fileName,
        extension: ext,
        contentHash: hash,
        sizeBytes: bytes.length,
        addedAt: DateTime.now().millisecondsSinceEpoch,
        filePath: savedPath,
        bytesBase64: bytesBase64,
      );

      final updatedList = [...state.importedFonts, entry];
      state = state.copyWith(
        importedFonts: updatedList,
        selectedFontId: entry.id,
        loadedCustomFamilies: {...state.loadedCustomFamilies, familyName},
      );
      await _persistImported(updatedList);
      await ref
          .read(sharedPreferencesProvider)
          .setString(_prefSelectedFont, entry.id);

      return FontImportResult(success: true, font: entry);
    } catch (e, st) {
      AppLogger.error('FontManager', 'Import failed', e, st);
      return FontImportResult(
        success: false,
        error: 'Failed to import font: $e',
      );
    }
  }

  Future<void> renameImportedFont(String id, String newLabel) async {
    final trimmed = newLabel.trim();
    if (trimmed.isEmpty) return;
    final updated = state.importedFonts
        .map((f) => f.id == id ? f.copyWith(label: trimmed) : f)
        .toList();
    state = state.copyWith(importedFonts: updated);
    await _persistImported(updated);
  }

  Future<void> deleteImportedFont(String id) async {
    final target =
        state.importedFonts.where((f) => f.id == id).firstOrNull;
    if (target == null) return;
    if (target.filePath != null && FontFileStorage.supportsDiskStorage) {
      await FontFileStorage.deleteFontFile(target.filePath!);
    }
    final updated = state.importedFonts.where((f) => f.id != id).toList();
    final nextSelected = state.selectedFontId == id
        ? FontManager.defaultFontId
        : state.selectedFontId;
    state = state.copyWith(
      importedFonts: updated,
      selectedFontId: nextSelected,
    );
    await _persistImported(updated);
    await ref
        .read(sharedPreferencesProvider)
        .setString(_prefSelectedFont, nextSelected);
  }

  Future<void> updateCustomization(FontCustomization next) async {
    state = state.copyWith(customization: next);
    await ref
        .read(sharedPreferencesProvider)
        .setString(_prefFontCustom, jsonEncode(next.toJson()));
  }

  Future<void> resetToDefault() async {
    state = state.copyWith(
      selectedFontId: FontManager.defaultFontId,
      customization: const FontCustomization(),
    );
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_prefSelectedFont, FontManager.defaultFontId);
    await prefs.remove(_prefFontCustom);
  }

  Future<void> _persistImported(List<ImportedFont> list) async {
    await ref
        .read(sharedPreferencesProvider)
        .setString(
          _prefImportedFonts,
          jsonEncode(list.map((f) => f.toJson()).toList()),
        );
  }
}

final fontManagerProvider =
    NotifierProvider<FontManagerNotifier, FontState>(FontManagerNotifier.new);
