// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:verdant_esp/app/app.dart';

void main() {
  testWidgets('VerdantApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: VerdantApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    // Verify that the root MaterialApp builds.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
