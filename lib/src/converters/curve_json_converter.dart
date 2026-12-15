import 'package:flutter/animation.dart';
import 'package:json_annotation/json_annotation.dart';

import '../extensions/curve_extension.dart';

class CurveJsonConverter implements JsonConverter<Curve, String?> {
  static const defaultCurve = Curves.easeInOutSine;

  const CurveJsonConverter();

  @override
  Curve fromJson(String? s) {
    if (s == null) {
      return defaultCurve;
    }

    final curve = s.buildCurve;
    if (curve == null) {
      throw FormatException('Unknown curve name.', s);
    }

    return curve;
  }

  @override
  String toJson(Curve o) {
    final name = o.s;
    if (name.isEmpty) {
      throw ArgumentError.value(
        o,
        'o',
        'Curve is outside the serializable vocabulary.',
      );
    }

    return name;
  }
}
