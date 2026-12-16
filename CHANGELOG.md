# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Changed

- Raised the minimum Dart SDK constraint to `>=3.13.0 <4.0.0` for the current runtime dependency line.
- Raised the minimum Flutter constraint to `>=3.47.0` for the current Flutter package dependency line.
- Updated fleet-internal dependency constraints to the new published line: `json_dart` `^1.1.0`.
- Updated development dependency constraints: `json_annotation` `^4.12.0`.
- Removed deprecated lint-rule entries from the analyzer configuration.

## 1.0.0

### Breaking

- Renamed the colliding `Orientation` string helpers to `buildOrientation` and `isOrientation`; `buildDeviceOrientation` remains reserved for `DeviceOrientation`.

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Widened the `json_dart` constraint to accept both the previously published 0.x line and the 1.x stabilization line.
- Made `stableColor` use an explicit deterministic FNV-1a hash instead of runtime object hash codes.
- Canonicalized `Aware` screen dimensions symmetrically for portrait and landscape data.
- Migrated color channel accessors off deprecated getters and removed dead analyzer plugin configuration.
- Updated `material_ui` to 1.14.0 and corrected package metadata.

### Fixed

- Nullable size JSON conversion now round-trips null as null instead of becoming `Size.zero` or an empty list.
- Expanded standard curve serialization; malformed curve names now throw `FormatException` and unsupported curve objects throw `ArgumentError` instead of silently changing meaning.
- Size-string parsing rejects malformed input consistently in debug and release builds.
- `Aware.sjson` now emits valid JSON.

### Docs

- Replaced the template README with real usage and verification documentation.

### CI/Infra

- Replaced the empty test placeholder with behavioral coverage for colors, sizes, curves, orientation, and `Aware`.

## 0.1.0

### Added

- Initial release.
