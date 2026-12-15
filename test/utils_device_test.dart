import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_helpers/flutter_helpers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Orientation;

void main() {
  group('stableColor', () {
    const colors = <ui.Color>[
      ui.Color(0xFF000001),
      ui.Color(0xFF000002),
      ui.Color(0xFF000003),
    ];

    test('uses a deterministic FNV-1a hash rather than runtime hashCode', () {
      // FNV-1a/32('hello') == 0x4f9f2cab, and 0x4f9f2cab % 3 == 0.
      expect(stableColor('hello', colors), colors[0]);
      // FNV-1a/32('flutter') == 0x175c54d9, and 0x175c54d9 % 3 == 2.
      expect(stableColor('flutter', colors), colors[2]);
    });

    test('returns the same color for repeated input', () {
      expect(
          stableColor('repeatable', colors), stableColor('repeatable', colors));
    });
  });

  group('randomColor', () {
    test('selects a member of the provided palette', () {
      const colors = <ui.Color>[
        ui.Color(0xFF000001),
        ui.Color(0xFF000002),
      ];

      expect(colors, contains(randomColor(colors)));
    });
  });

  group('orientation extensions', () {
    test('serializes and parses Orientation values', () {
      expect(Orientation.portrait.sd, 'portrait');
      expect(Orientation.landscape.sd, 'landscape');
      expect('portrait'.buildOrientation, Orientation.portrait);
      expect('landscape'.buildOrientation, Orientation.landscape);
      expect('unexpected'.buildOrientation, isNull);
      expect('portrait'.isOrientation, isTrue);
      expect('unexpected'.isOrientation, isFalse);
    });

    test('serializes and parses DeviceOrientation values', () {
      expect(DeviceOrientation.portraitUp.sd, 'portrait up');
      expect(DeviceOrientation.portraitDown.sd, 'portrait down');
      expect(DeviceOrientation.landscapeLeft.sd, 'landscape left');
      expect(DeviceOrientation.landscapeRight.sd, 'landscape right');

      expect('portrait'.buildDeviceOrientation, DeviceOrientation.portraitUp);
      expect(
        'landscape'.buildDeviceOrientation,
        DeviceOrientation.landscapeLeft,
      );
      expect(
        'portrait down'.buildDeviceOrientation,
        DeviceOrientation.portraitDown,
      );
      expect(
        'landscape right'.buildDeviceOrientation,
        DeviceOrientation.landscapeRight,
      );
    });

    test('classifies orientation families', () {
      expect(DeviceOrientation.portraitUp.isPortrait, isTrue);
      expect(DeviceOrientation.portraitDown.isPortrait, isTrue);
      expect(DeviceOrientation.landscapeLeft.isLandscape, isTrue);
      expect(DeviceOrientation.landscapeRight.isLandscape, isTrue);
      expect(DeviceOrientation.portraitUp.ss, 'portrait');
      expect(DeviceOrientation.landscapeRight.ss, 'landscape');
    });
  });
}
