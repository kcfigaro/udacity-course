// Copyright 2018 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:unit_converter/category.dart';
import 'package:unit_converter/unit.dart';

void main() {
  group('Category', () {
    final units = <Unit>[
      Unit(name: 'Meter', conversion: 1.0),
      Unit(name: 'Kilometer', conversion: 0.001),
    ];

    test('stores name, color, units, and iconLocation', () {
      final category = Category(
        name: 'Length',
        color: Colors.blue,
        units: units,
        iconLocation: 'assets/icons/length.png',
      );
      expect(category.name, 'Length');
      expect(category.color, Colors.blue);
      expect(category.units, hasLength(2));
      expect(category.units[0].name, 'Meter');
      expect(category.iconLocation, 'assets/icons/length.png');
    });
  });
}
