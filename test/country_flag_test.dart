import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CountryFlag Widget Tests', () {
    testWidgets('CountryFlag renders with alpha-2 code', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlag.tryFromCode('US'),
          ),
        ),
      );

      expect(find.byType(CountryFlag), findsOneWidget);
    });

    testWidgets('CountryFlag renders with custom height', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlag.tryFromCode(
              'GB',
              height: 100,
            ),
          ),
        ),
      );

      expect(find.byType(CountryFlag), findsOneWidget);
    });

    testWidgets('CountryFlag renders with circle shape', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlag.tryFromCode(
              'FR',
              height: 80,
              shape: FlagShape.circle,
              aspectRatio: FlagAspectRatio.ratio1x1,
            ),
          ),
        ),
      );

      expect(find.byType(CountryFlag), findsOneWidget);
    });

    testWidgets('CountryFlag renders with rounded rectangle shape',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlag.tryFromCode(
              'DE',
              height: 60,
              shape: FlagShape.roundedRectangle,
              borderRadius: 12,
            ),
          ),
        ),
      );

      expect(find.byType(CountryFlag), findsOneWidget);
    });

    testWidgets('CountryFlag renders with 1x1 aspect ratio', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountryFlag.tryFromCode(
              'IT',
              height: 70,
              aspectRatio: FlagAspectRatio.ratio1x1,
            ),
          ),
        ),
      );

      expect(find.byType(CountryFlag), findsOneWidget);
    });

    test('FlagShape enum has correct values', () {
      expect(FlagShape.values.length, 3);
      expect(FlagShape.values, contains(FlagShape.rectangle));
      expect(FlagShape.values, contains(FlagShape.circle));
      expect(FlagShape.values, contains(FlagShape.roundedRectangle));
    });

    test('FlagAspectRatio enum has correct values', () {
      expect(FlagAspectRatio.values.length, 2);
      expect(FlagAspectRatio.values, contains(FlagAspectRatio.ratio4x3));
      expect(FlagAspectRatio.values, contains(FlagAspectRatio.ratio1x1));
    });
  });
}
