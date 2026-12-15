import 'dart:ui' as ui;

extension SizeStringExtension on ui.Size {
  String get likeString => '${width.toInt()}x${height.toInt()}';

  double get aspectRatio => width / height;

  ui.Size get swapped => ui.Size(height, width);
}

// \see Vector2PositionExtension
extension StringSizeExtension on String {
  /// Examples:
  ///   4096 => 4096x4096
  ///   "4096 3072"
  ///   "4096, 3072"
  ///   "4096 x 3072"
  ///   "4096x3072"
  ///   "4096 X 3072"
  ///   "4096X3072"
  /// \todo Rename `toGetter`s to `likeGetter`s for all extensions.
  ui.Size get likeSize {
    final s = trim();
    if (s.isEmpty) {
      throw FormatException('Expected one or two numeric dimensions.', this);
    }

    final parts = s.split(RegExp('[ ,xX]+'));
    if (parts.length > 2) {
      throw FormatException(
        'Expected at most two numeric dimensions.',
        this,
      );
    }

    final x = double.tryParse(parts.first);
    if (x == null) {
      throw FormatException(
        'Cannot parse the first dimension.',
        this,
      );
    }

    if (parts.length == 1) {
      return ui.Size(x, x);
    }

    final y = double.tryParse(parts[1]);
    if (y == null) {
      throw FormatException(
        'Cannot parse the second dimension.',
        this,
      );
    }

    return ui.Size(x, y);
  }
}
