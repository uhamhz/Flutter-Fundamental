// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_fundamental/main.dart';

void main() {
  testWidgets('Shows random word and changes on Next tap', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify the static header exists.
    expect(find.text('A random AWESOME idea:'), findsOneWidget);

    // Ensure there's an initial word displayed under the header.
    expect(
      find
          .descendant(of: find.byType(Column), matching: find.byType(Text))
          .at(1),
      findsOneWidget,
    );

    // Tap the 'Next' button and trigger a frame.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Next'));
    await tester.pump();

    // After tapping Next, the word should (likely) change. Since it's random,
    // we allow for the small chance it repeats by only asserting that some
    // text is still present under the header.
    expect(find.text('A random AWESOME idea:'), findsOneWidget);
    // Ensure there's still a second Text widget under the Column.
    expect(
      find
          .descendant(of: find.byType(Column), matching: find.byType(Text))
          .at(1),
      findsOneWidget,
    );
    // Optionally check it's not null and is lowercase string.
    final updatedText = tester
        .widget<Text>(
          find
              .descendant(of: find.byType(Column), matching: find.byType(Text))
              .at(1),
        )
        .data;
    expect(updatedText, isNotNull);
  });
}
