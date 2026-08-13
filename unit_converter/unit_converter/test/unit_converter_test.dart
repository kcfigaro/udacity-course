// Copyright 2018 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:unit_converter/category.dart';
import 'package:unit_converter/unit.dart';
import 'package:unit_converter/unit_converter.dart';

void main() {
  const category = Category(
    name: 'Length',
    color: ColorSwatch(0xFF6AB7A8, {
      'highlight': Color(0xFF6AB7A8),
      'splash': Color(0xFF0ABC9B),
      'error': Color(0xFF912D2D),
    }),
    units: <Unit>[
      Unit(name: 'Meter', conversion: 1.0),
      Unit(name: 'Kilometer', conversion: 0.001),
      Unit(name: 'Centimeter', conversion: 100.0),
    ],
    iconLocation: 'assets/icons/length.png',
  );

  Widget buildConverter({Category cat = category}) {
    return MaterialApp(
      home: Scaffold(
        body: UnitConverter(category: cat),
      ),
    );
  }

  Future<void> enterInput(WidgetTester tester, String input) async {
    await tester.enterText(find.byType(TextField), input);
    await tester.pumpAndSettle();
  }

  group('UnitConverter', () {
    testWidgets('shows input, output, and unit dropdowns',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildConverter());
      expect(find.text('Input'), findsOneWidget);
      expect(find.text('Output'), findsOneWidget);
      expect(find.byType(DropdownButton), findsNWidgets(2));
      // Defaults to the first two units of the category.
      expect(find.text('Meter'), findsWidgets);
      expect(find.text('Kilometer'), findsWidgets);
    });

    testWidgets('converts using the unit conversion factors',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildConverter());
      // Default: Meter (1.0) -> Kilometer (0.001)
      await enterInput(tester, '100');
      expect(find.text('0.1'), findsOneWidget);
    });

    testWidgets('trims trailing zeros from the conversion',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildConverter());
      // 10 * (0.001 / 1.0) = 0.01, formatted from '0.01000000'
      await enterInput(tester, '10');
      expect(find.text('0.01'), findsOneWidget);
      // 1000 * (0.001 / 1.0) = 1, formatted from '1.000000'
      await enterInput(tester, '1000');
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('shows a validation error for non-numerical input',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildConverter());
      await enterInput(tester, '5..0');
      expect(find.text('Invalid number entered'), findsOneWidget);
      // A valid input clears the error.
      await enterInput(tester, '5.0');
      expect(find.text('Invalid number entered'), findsNothing);
    });

    testWidgets('clears the output when the input is cleared',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildConverter());
      await enterInput(tester, '100');
      expect(find.text('0.1'), findsOneWidget);
      await enterInput(tester, '');
      expect(find.text('0.1'), findsNothing);
    });

    testWidgets('recomputes the conversion when the to-unit changes',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildConverter());
      await enterInput(tester, '2');
      expect(find.text('0.002'), findsOneWidget);
      // Switch the to-unit from Kilometer to Centimeter.
      await tester.tap(find.byType(DropdownButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Centimeter').last);
      await tester.pumpAndSettle();
      // 2 * (100.0 / 1.0) = 200
      expect(find.text('200'), findsOneWidget);
    });

    testWidgets('updates units when the category changes',
        (WidgetTester tester) async {
      const otherCategory = Category(
        name: 'Time',
        color: ColorSwatch(0xFF6AB7A8, {
          'highlight': Color(0xFF6AB7A8),
          'splash': Color(0xFF0ABC9B),
        }),
        units: <Unit>[
          Unit(name: 'Second', conversion: 1.0),
          Unit(name: 'Minute', conversion: 1 / 60),
        ],
        iconLocation: 'assets/icons/time.png',
      );
      await tester.pumpWidget(buildConverter());
      expect(find.text('Meter'), findsWidgets);
      await tester.pumpWidget(buildConverter(cat: otherCategory));
      await tester.pumpAndSettle();
      expect(find.text('Second'), findsWidgets);
      expect(find.text('Meter'), findsNothing);
    });
  });
}
