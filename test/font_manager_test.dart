import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nova_store/core/theme/font_manager.dart';

void main() {
  group('FontManager', () {
    test('includes all 7 required built-in fonts', () {
      final names = FontManager.builtInFonts.map((f) => f.label).toSet();
      expect(
        names,
        containsAll([
          'Inter',
          'Roboto',
          'Poppins',
          'Nunito',
          'Plus Jakarta Sans',
          'Outfit',
          'Manrope',
        ]),
      );
    });

    test('validates TTF and OTF header magic bytes', () {
      final validTtf = Uint8List.fromList([
        0x00, 0x01, 0x00, 0x00, 0, 0, 0, 0, 0, 0, 0, 0,
      ]);
      final validOtf = Uint8List.fromList([
        0x4F, 0x54, 0x54, 0x4F, 0, 0, 0, 0, 0, 0, 0, 0,
      ]);
      final invalid = Uint8List.fromList([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]);

      expect(FontManager.isValidFontBytes(validTtf), isTrue);
      expect(FontManager.isValidFontBytes(validOtf), isTrue);
      expect(FontManager.isValidFontBytes(invalid), isFalse);
      expect(FontManager.isValidFontBytes(Uint8List(4)), isFalse);
    });

    test('exposes only weights supported by selected font', () {
      final robotoWeights = FontManager.supportedWeightsFor('roboto', const []);
      expect(robotoWeights, contains(FontWeight.w400));
      expect(robotoWeights, contains(FontWeight.w700));
      expect(robotoWeights, isNot(contains(FontWeight.w600)));

      final interWeights = FontManager.supportedWeightsFor('inter', const []);
      expect(interWeights.length, 9);
    });

    test('clamps customization values safely', () {
      const c = FontCustomization();
      final updated = c.copyWith(
        sizeScale: 5.0,
        headingScale: 0.1,
        bodyScale: 2.0,
        letterSpacing: 10.0,
      );
      expect(updated.sizeScale, 1.30);
      expect(updated.headingScale, 0.85);
      expect(updated.bodyScale, 1.30);
      expect(updated.letterSpacing, 2.0);
    });
  });
}
