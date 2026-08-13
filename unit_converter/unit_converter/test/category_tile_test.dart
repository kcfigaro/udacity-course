// Copyright 2018 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:unit_converter/category.dart';
import 'package:unit_converter/category_tile.dart';
import 'package:unit_converter/unit.dart';

void main() {
  const category = Category(
    name: 'Length',
    color: ColorSwatch(0xFF6AB7A8, {
      'highlight': Color(0xFF6AB7A8),
      'splash': Color(0xFF0ABC9B),
    }),
    units: <Unit>[
      Unit(name: 'Meter', conversion: 1.0),
      Unit(name: 'Kilometer', conversion: 0.001),
    ],
    iconLocation: 'assets/icons/length.png',
  );

  Widget buildTile({ValueChanged<Category> onTap}) {
    return MaterialApp(
      home: Scaffold(
        body: CategoryTile(
          category: category,
          onTap: onTap,
        ),
      ),
    );
  }

  group('CategoryTile', () {
    testWidgets('displays the category name and icon',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTile(onTap: (_) {}));
      expect(find.text('Length'), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('invokes onTap with its category when tapped',
        (WidgetTester tester) async {
      Category tapped;
      await tester.pumpWidget(buildTile(onTap: (c) => tapped = c));
      await tester.tap(find.byType(InkWell));
      expect(tapped, category);
    });

    testWidgets('is disabled when onTap is null',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildTile());
      final inkWell = tester.widget<InkWell>(find.byType(InkWell));
      expect(inkWell.onTap, isNull);
    });
  });
}
