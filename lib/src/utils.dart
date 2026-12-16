import 'dart:convert';
import 'dart:io' as io show Platform;
import 'dart:math';
import 'dart:ui' as ui;

import 'package:dart_helpers/dart_helpers.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:package_info_plus/package_info_plus.dart';

Future<String> get appVersion async =>
    '${(await PackageInfo.fromPlatform()).version}'
    '.$operatingSystemOneLetter';

// For unit tests.
// \see debugCheckHasMediaQuery()
bool isCorrectContext(material.BuildContext context) {
  try {
    return context.widget is material.MediaQuery ||
        context.findAncestorWidgetOfExactType<material.MediaQuery>() != null;
  } catch (_) {
    return false;
  }
}

List<ui.Color> get allColors => [
  ...material.Colors.primaries,
  ...material.Colors.accents,
];

ui.Color get randomAccentColor => randomColor(material.Colors.accents);

ui.Color get randomPrimaryColor => randomColor(material.Colors.primaries);

ui.Color randomColor([List<ui.Color>? source]) =>
    (source ?? allColors)[Random().nextInt((source ?? allColors).length)];

ui.Color stableColor(String text, [List<ui.Color>? source]) {
  final colors = source ?? allColors;
  return colors[_stableStringHash(text) % colors.length];
}

int _stableStringHash(String text) {
  var hash = 0x811c9dc5;
  for (final byte in utf8.encode(text)) {
    hash ^= byte;
    hash = (hash * 0x01000193) & 0xffffffff;
  }

  return hash;
}

bool get isFlutterTestEnvironment =>
    io.Platform.environment.containsKey('FLUTTER_TEST');
