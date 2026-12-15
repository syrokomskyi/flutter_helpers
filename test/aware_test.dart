import 'dart:convert';
import 'dart:ui' as ui;

import 'package:dart_helpers/dart_helpers.dart';
import 'package:flutter_helpers/flutter_helpers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class TestMediaQueryData extends MediaQueryData {
  const TestMediaQueryData({
    required this.orientationOverride,
    super.size,
    super.devicePixelRatio,
  });

  final Orientation orientationOverride;

  @override
  Orientation get orientation => orientationOverride;
}

Future<Aware> pumpAware(
  WidgetTester tester, {
  required ui.Size size,
  Orientation orientation = Orientation.portrait,
  double devicePixelRatio = 1.0,
  Vector2? defaultScreenSize,
}) async {
  late Aware aware;
  await tester.pumpWidget(
    MediaQuery(
      data: TestMediaQueryData(
        size: size,
        orientationOverride: orientation,
        devicePixelRatio: devicePixelRatio,
      ),
      child: Builder(
        builder: (context) {
          aware = Aware(
            context,
            defaultScreenSize ?? Vector2(123, 456),
          );
          return const SizedBox();
        },
      ),
    ),
  );
  return aware;
}

void main() {
  group('Aware.screenSize', () {
    testWidgets('keeps matching portrait dimensions', (tester) async {
      final aware = await pumpAware(
        tester,
        size: const ui.Size(400, 800),
        orientation: Orientation.portrait,
      );

      expect(aware.screenSize(), Vector2(400, 800));
    });

    testWidgets('canonicalizes narrow landscape media data', (tester) async {
      final aware = await pumpAware(
        tester,
        size: const ui.Size(400, 800),
        orientation: Orientation.landscape,
      );

      expect(aware.screenSize(), Vector2(800, 400));
    });

    testWidgets('canonicalizes wide portrait media data symmetrically', (
      tester,
    ) async {
      final aware = await pumpAware(
        tester,
        size: const ui.Size(800, 400),
        orientation: Orientation.portrait,
      );

      expect(aware.screenSize(), Vector2(400, 800));
    });

    testWidgets('uses device pixel ratio for real screen size', (tester) async {
      final aware = await pumpAware(
        tester,
        size: const ui.Size(400, 800),
        orientation: Orientation.portrait,
        devicePixelRatio: 2.5,
      );

      expect(aware.realScreenSize(), Vector2(1000, 2000));
    });
  });

  group('Aware test-environment fallback', () {
    testWidgets('uses the configured default without a MediaQuery ancestor', (
      tester,
    ) async {
      late Aware aware;
      await tester.pumpWidget(
        RawView(
          view: tester.view,
          child: Builder(
            builder: (context) {
              aware = Aware(context, Vector2(123, 456));
              return const SizedBox();
            },
          ),
        ),
        wrapWithView: false,
      );

      expect(aware.screenSize(), Vector2(123, 456));
      expect(aware.devicePixelRatio(), 1.0);
      expect(aware.screenOrientation(), Orientation.portrait);
    });
  });

  group('AwareJsonExtension', () {
    testWidgets('sjson emits parseable JSON', (tester) async {
      final aware = await pumpAware(
        tester,
        size: const ui.Size(400, 800),
        orientation: Orientation.portrait,
      );

      final decoded = jsonDecode(aware.sjson) as Map<String, dynamic>;
      expect(
          decoded.keys,
          containsAll(<String>[
            'screen size',
            'screen orientation',
          ]));
      expect(decoded['screen size'], <num>[400, 800]);
      expect(decoded['screen orientation'], 'portrait');
    });
  });
}
