// Copyright 2018 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:unit_converter/api.dart';

/// Routes all HTTP requests through an unreachable proxy so that they fail
/// deterministically, without real network access.
class _UnreachableHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext context) {
    final client = super.createHttpClient(context);
    client.findProxy = (uri) => 'PROXY 127.0.0.1:1';
    return client;
  }
}

void main() {
  group('apiCategory', () {
    test('describes the Currency endpoint', () {
      expect(apiCategory['name'], 'Currency');
      expect(apiCategory['route'], 'currency');
    });
  });

  group('Api with unreachable network', () {
    setUp(() {
      HttpOverrides.global = _UnreachableHttpOverrides();
    });

    tearDown(() {
      HttpOverrides.global = null;
    });

    test('getUnits returns null', () async {
      final api = Api();
      final units = await api.getUnits('currency');
      expect(units, isNull);
    });

    test('convert returns null', () async {
      final api = Api();
      final conversion =
          await api.convert('currency', '1.0', 'US Dollar', 'Euro');
      expect(conversion, isNull);
    });
  });
}
