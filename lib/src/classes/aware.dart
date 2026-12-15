import 'package:dart_helpers/dart_helpers.dart';
import 'package:material_ui/material_ui.dart';

import '../extensions/device_extension.dart';
import '../utils.dart';

/// \see https://docs.flutter.dev/development/ui/assets-and-images#resolution-aware
/// \see https://en.wikipedia.org/wiki/Aspect_ratio_(image)
class Aware {
  final BuildContext _context;
  final Vector2 defaultScreenSize;

  const Aware(this._context, this.defaultScreenSize);

  PreferredAspect get preferredAspect => PreferredAspect(screenSize());

  Vector2 realScreenSize() => screenSize() * devicePixelRatio();

  Vector2 screenSize() {
    if (!isCorrectContext(_context) && isFlutterTestEnvironment) {
      return defaultScreenSize;
    }

    final ss = MediaQuery.of(_context).size;
    final size = Vector2(ss.width, ss.height);

    if (isScreenLandscape()) {
      return size.x >= size.y ? size : size.swapped;
    }

    return size.x <= size.y ? size : size.swapped;
  }

  double devicePixelRatio() => isCorrectContext(_context)
      ? MediaQuery.of(_context).devicePixelRatio
      : 1.0;

  Orientation screenOrientation() => isCorrectContext(_context)
      ? MediaQuery.of(_context).orientation
      : Orientation.portrait;

  static Orientation orientation(Vector2 size) =>
      size.x > size.y ? Orientation.landscape : Orientation.portrait;

  bool isScreenLandscape() => screenOrientation().isLandscape;

  bool isScreenPortrait() => screenOrientation().isPortrait;

  static bool isLandscape(Vector2 size) => orientation(size).isLandscape;

  static bool isPortrait(Vector2 size) => orientation(size).isPortrait;

  Vector2? realScreenBestSize(List<Vector2> spriteSizes) =>
      PreferredAspect(realScreenSize()).bestSize(spriteSizes);
}
