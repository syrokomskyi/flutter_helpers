# Flutter Helpers

Helpers for Flutter application development, built on top of `dart_helpers`.

This package is currently internal to the workspace (`publish_to: none`). It provides small, composable utilities for resolution-aware sizing, orientation serialization, deterministic color selection, and JSON conversion of common Flutter value types.

## Features

- Resolution-aware screen helpers through `Aware`:
  - logical and physical screen dimensions;
  - orientation-canonical dimensions;
  - best available sprite size selection through `PreferredAspect`.
- JSON converters:
  - `ColorJsonConverter` for ARGB hex colors;
  - `CurveJsonConverter` for the named standard `Curves` vocabulary;
  - `SizeIntJsonConverter` and `SizeIntNullJsonConverter` for integer-rounded sizes.
- String/value extensions:
  - parse dimensions such as `4096`, `4096x3072`, or `4096 x 3072` with `likeSize`;
  - serialize and parse `Orientation` and `DeviceOrientation` values;
  - convert sizes with `likeString`, `swapped`, and `aspectRatio`.
- Color helpers:
  - brighten colors while preserving alpha;
  - select random palette colors;
  - select a deterministic color for a string with `stableColor`.

## Usage

### Resolution-aware dimensions

```dart
final aware = Aware(context, Vector2(1024, 768));
final logicalSize = aware.screenSize();
final physicalSize = aware.realScreenSize();
```

`Aware` canonicalizes dimensions by orientation: portrait dimensions are height-major and landscape dimensions are width-major. In widget tests without a `MediaQuery`, the provided default size is used.

### Size parsing and JSON conversion

```dart
final size = '4096 x 3072'.likeSize;

const sizeConverter = SizeIntNullJsonConverter();
final encoded = sizeConverter.toJson(size);
final decoded = sizeConverter.fromJson(encoded);
```

Malformed dimension strings throw `FormatException` consistently in debug and release builds. The nullable converter preserves null as null; a concrete zero size remains a distinct two-number value.

### Curve JSON conversion

```dart
const converter = CurveJsonConverter();
final name = converter.toJson(Curves.fastOutSlowIn);
final curve = converter.fromJson(name);
```

Only curves in `CurveExtension.curveList` are serializable. Unknown serialized names throw `FormatException`; unsupported curve objects throw `ArgumentError` instead of silently becoming another curve.

### Orientation values

```dart
final orientation = 'portrait'.buildOrientation;
final deviceOrientation = 'landscape right'.buildDeviceOrientation;
```

`buildOrientation` parses the Flutter `Orientation` enum. `buildDeviceOrientation` parses the richer `DeviceOrientation` enum and accepts the canonical values `portrait` and `landscape` as `portraitUp` and `landscapeLeft`.

### Deterministic colors

```dart
final color = stableColor('owner-name');
final accent = randomAccentColor;
```

`stableColor` uses an explicit deterministic FNV-1a hash rather than Dart runtime object hash codes, so equal strings map to the same palette entry consistently.

## Verification

```sh
flutter pub get
flutter analyze --fatal-infos --fatal-warnings
flutter test
```

## License

The MIT License, see [LICENSE](LICENSE).
