import 'dart:ui' as ui;

import 'package:flutter_helpers/flutter_helpers.dart';
import 'package:flutter_test/flutter_test.dart';

/// Behavioral coverage for the color extensions and JSON converters —
/// the pure-logic heart of the package.
void main() {
  group('ColorIntExtension', () {
    test('toColor round-trips the int value', () {
      const value = 0xFF112233;
      final c = value.toColor;
      expect(c.toARGB32(), value);
    });
  });

  group('ColorColorExtension.brighten', () {
    test('increases rgb channels', () {
      const base = ui.Color(0xFF404040);
      final brighter = base.brighten(50);
      expect((brighter.toARGB32() >> 16) & 0xff, greaterThan(0x40));
    });

    test('preserves alpha', () {
      const base = ui.Color(0x80102030);
      final brighter = base.brighten(20);
      expect((brighter.toARGB32() >> 24) & 0xff, 0x80);
    });

    test('rejects out-of-range percent', () {
      const base = ui.Color(0xFF404040);
      expect(() => base.brighten(0), throwsA(isA<AssertionError>()));
      expect(() => base.brighten(101), throwsA(isA<AssertionError>()));
    });
  });

  group('ColorJsonConverter', () {
    const converter = ColorJsonConverter();

    test('fromJson parses a hex color string', () {
      final c = converter.fromJson('#112233');
      expect(c.toARGB32(), 0xFF112233);
    });

    test('fromJson falls back to default for null', () {
      expect(converter.fromJson(null), defaultColor);
    });

    test('round-trip preserves the color', () {
      const c = ui.Color(0xFF112233);
      final json = converter.toJson(c);
      final back = converter.fromJson(json);
      expect(back.toARGB32(), c.toARGB32());
    });
  });
}
