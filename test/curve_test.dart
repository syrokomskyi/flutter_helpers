import 'package:flutter/animation.dart';
import 'package:flutter_helpers/flutter_helpers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CurveJsonConverter', () {
    const converter = CurveJsonConverter();

    test('uses the documented default only for missing data', () {
      expect(converter.fromJson(null), CurveJsonConverter.defaultCurve);
    });

    test('round-trips representative standard curves', () {
      for (final curve in <Curve>[
        Curves.linear,
        Curves.easeIn,
        Curves.easeInOutSine,
        Curves.fastOutSlowIn,
        Curves.bounceOut,
      ]) {
        expect(
          converter.fromJson(converter.toJson(curve)),
          same(curve),
          reason: 'The curve must serialize by a stable public name.',
        );
      }
    });

    test('round-trips every named curve in the public vocabulary', () {
      for (final entry in CurveExtension.curveList.entries) {
        expect(converter.toJson(entry.value), entry.key);
        expect(converter.fromJson(entry.key), same(entry.value));
      }
    });

    test('rejects malformed serialized names in all build modes', () {
      for (final input in <String>['', 'not-a-curve', ' ease ']) {
        expect(
          () => converter.fromJson(input),
          throwsFormatException,
          reason: 'Input `$input` must not silently become the default curve.',
        );
      }
    });

    test('rejects curves outside the serializable vocabulary', () {
      expect(
        () => converter.toJson(const Cubic(0.1, 0.2, 0.3, 0.4)),
        throwsArgumentError,
      );
    });
  });
}
