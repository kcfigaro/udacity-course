// Copyright 2018 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';

import 'package:unit_converter/unit.dart';

void main() {
  group('Unit', () {
    test('stores name and conversion', () {
      final unit = Unit(name: 'Meter', conversion: 1.0);
      expect(unit.name, 'Meter');
      expect(unit.conversion, 1.0);
    });

    test('fromJson parses name and conversion', () {
      final unit = Unit.fromJson({'name': 'Kilometer', 'conversion': 0.001});
      expect(unit.name, 'Kilometer');
      expect(unit.conversion, 0.001);
    });

    test('fromJson converts integer conversion to double', () {
      final unit = Unit.fromJson({'name': 'Meter', 'conversion': 1});
      expect(unit.conversion, isA<double>());
      expect(unit.conversion, 1.0);
    });

    test('fromJson asserts on missing name', () {
      expect(() => Unit.fromJson({'conversion': 1.0}), throwsAssertionError);
    });

    test('fromJson asserts on missing conversion', () {
      expect(() => Unit.fromJson({'name': 'Meter'}), throwsAssertionError);
    });
  });
}
