import 'dart:ui' as ui;

import 'package:flutter_helpers/flutter_helpers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SizeIntNullJsonConverter', () {
    const converter = SizeIntNullJsonConverter();

    test('round-trips null as null', () {
      expect(converter.toJson(null), isNull);
      expect(converter.fromJson(null), isNull);
    });

    test('preserves a concrete zero size distinctly from null', () {
      expect(converter.toJson(ui.Size.zero), <double>[0.0, 0.0]);
      expect(converter.fromJson(const <num>[0, 0]), ui.Size.zero);
    });

    test('treats a short legacy/malformed list as absent nullable data', () {
      expect(converter.fromJson(const <num>[]), isNull);
      expect(converter.fromJson(const <num>[10]), isNull);
    });

    test('rounds numeric values to integer-like doubles', () {
      expect(
        converter.fromJson(const <num>[10.4, 20.6]),
        const ui.Size(10.0, 21.0),
      );
    });
  });

  group('SizeIntJsonConverter', () {
    const converter = SizeIntJsonConverter();

    test('round-trips a size', () {
      const size = ui.Size(10.0, 20.0);
      expect(converter.fromJson(converter.toJson(size)), size);
    });
  });

  group('StringSizeExtension.likeSize', () {
    test('parses a single dimension as a square', () {
      expect('4096'.likeSize, const ui.Size(4096.0, 4096.0));
    });

    test('parses supported two-dimension separators', () {
      const expected = ui.Size(4096.0, 3072.0);
      expect('4096 3072'.likeSize, expected);
      expect('4096, 3072'.likeSize, expected);
      expect('4096 x 3072'.likeSize, expected);
      expect('4096x3072'.likeSize, expected);
      expect('4096X3072'.likeSize, expected);
    });

    test('rejects malformed input in all build modes', () {
      for (final input in <String>[
        '',
        'abc',
        '10 abc',
        'abc 20',
        '10 20 30',
      ]) {
        expect(
          () => input.likeSize,
          throwsFormatException,
          reason: 'Input `$input` must not be silently truncated or zeroed.',
        );
      }
    });
  });
}
