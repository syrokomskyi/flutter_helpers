# Change Log

All notable changes to the project `FlutterHelpers` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.


## Unreleased
- Fixed nullable size JSON conversion so null round-trips as null instead of becoming `Size.zero` or an empty list.
- Expanded standard curve serialization, made malformed curve names throw `FormatException`, and made unsupported curve objects throw `ArgumentError` instead of silently changing meaning.
- Made size-string parsing reject malformed input consistently in debug and release builds.
- Canonicalized `Aware` screen dimensions symmetrically for portrait and landscape data.
- Made `Aware.sjson` emit valid JSON.
- Renamed the colliding `Orientation` string helpers to `buildOrientation` and `isOrientation`; `buildDeviceOrientation` remains reserved for `DeviceOrientation`.
- Made `stableColor` use an explicit deterministic FNV-1a hash instead of runtime object hash codes.
- Replaced the template README with real usage and verification documentation, corrected package metadata, and updated `material_ui` to 1.14.0.
- Replaced the empty `void main() {}` test placeholder with behavioral coverage for colors, sizes, curves, orientation, and `Aware`.

- Migrated color channel accessors off the deprecated getters and removed dead analyzer plugin config.

## 0.1.0

* Initial release.
