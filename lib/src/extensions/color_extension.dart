import 'dart:ui' as ui;

import 'package:dart_helpers/dart_helpers.dart';

const defaultColor = ui.Color(defaultColorInt);

/// \see `ColorIntExtension` from the project `dart_helpers`.
extension ColorIntExtension on int {
  ui.Color get toColor => ui.Color(this);
}

extension ColorStringExtension on String {
  ui.Color get toColor => ui.Color(toColorInt);
}

extension ColorColorExtension on ui.Color {
  String get colorToArgbString => toARGB32().colorIntToArgbString;

  ui.Color brighten([int percent = 12]) {
    assert(
      1 <= percent && percent <= 100,
      'Percentage must be between 1 and 100.',
    );

    final p = percent / 100;

    // The exact ARGB32 bytes, formerly exposed via the deprecated
    // alpha/red/green/blue int getters.
    final argb = toARGB32();
    final a = (argb >> 24) & 0xff;
    final r = (argb >> 16) & 0xff;
    final g = (argb >> 8) & 0xff;
    final b = argb & 0xff;

    return ui.Color.fromARGB(
      a,
      r + ((255 - r) * p).round(),
      g + ((255 - g) * p).round(),
      b + ((255 - b) * p).round(),
    );
  }
}
