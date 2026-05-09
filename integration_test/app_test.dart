import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:szegedi_menetrendek/main.dart' as app;
import 'package:flutter/material.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('End-to-end test: Open app, navigate to settings, attempt to open login', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Verify we are on Home Screen (Járatok)
    expect(find.text('Járatok'), findsWidgets);

    // Tap on settings tab (assuming index 3 or icon is settings)
    await tester.tap(find.byIcon(Icons.settings).first);
    await tester.pumpAndSettle();

    // Verify Settings screen is open
    expect(find.text('Beállítások'), findsWidgets);

    // Tap on Bejelentkezés
    final loginTile = find.text('Bejelentkezés');
    if (loginTile.evaluate().isNotEmpty) {
      await tester.tap(loginTile.first);
      await tester.pumpAndSettle();

      // Verify Login Screen is open
      expect(find.text('Email'), findsWidgets);
      expect(find.text('Jelszó'), findsWidgets);
    }
  });
}
