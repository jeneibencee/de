// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:szegedi_menetrendek/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SzeMenetApp());

    // Verify that the app title is present.
    expect(find.text('Szegedi Menetrendek'), findsOneWidget);

    // Verify that "Kedvenc járatok" text is present.
    expect(find.text('Kedvenc járatok'), findsOneWidget);

    // Verify that at least one mock route is visible (e.g., route '2').
    expect(find.text('2'), findsOneWidget);
  });
}
