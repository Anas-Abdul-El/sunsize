// Widget tests: they open the app in a fake screen and press buttons,
// like a real user, then check what is shown.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sunsize/main.dart';

// Helper: open the app and press START to go to the calculator page.
Future<void> openCalculator(WidgetTester tester) async {
  await tester.pumpWidget(const SunSizeApp());
  await tester.tap(find.text('START'));
  await tester.pumpAndSettle(); // wait for the page animation to finish
}

void main() {
  testWidgets('app opens on the home page', (tester) async {
    await tester.pumpWidget(const SunSizeApp());

    expect(find.text('SunSize'), findsOneWidget);
    expect(find.text('START'), findsOneWidget);
  });

  testWidgets('calculator page shows the example appliances', (tester) async {
    await openCalculator(tester);

    expect(find.text('Fridge'), findsOneWidget);
    expect(find.text('CALCULATE'), findsOneWidget);
  });

  testWidgets('CALCULATE opens the results page', (tester) async {
    await openCalculator(tester);

    // Press the button and wait for the new page to open.
    await tester.ensureVisible(find.text('CALCULATE'));
    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    // We are on the results page now.
    expect(find.text('Your Results'), findsOneWidget);

    // Same numbers as in the proposal slide.
    expect(find.text('2.98 kWh'), findsOneWidget);
    expect(find.text('2 × 400 W'), findsOneWidget);
    expect(find.text('24 V 200 Ah'), findsOneWidget);
    expect(find.text('1 kVA'), findsOneWidget);

    // EDIT APPLIANCES takes us back to the calculator page.
    await tester.ensureVisible(find.text('EDIT APPLIANCES'));
    await tester.tap(find.text('EDIT APPLIANCES'));
    await tester.pumpAndSettle();
    expect(find.text('CALCULATE'), findsOneWidget);
  });

  testWidgets('pressing X deletes an appliance', (tester) async {
    await openCalculator(tester);

    // Tap the first red X (it belongs to the Fridge).
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pump();

    expect(find.text('Fridge'), findsNothing);
  });

  testWidgets('add a new appliance with the sheet', (tester) async {
    await openCalculator(tester);

    // Open the sheet
    await tester.ensureVisible(find.text('+ Add appliance'));
    await tester.tap(find.text('+ Add appliance'));
    await tester.pumpAndSettle();

    // Tap the "Fan" chip, it fills name = Fan and watts = 75
    await tester.tap(find.text('Fan'));
    await tester.pump();

    // Press ADD
    await tester.tap(find.text('ADD'));
    await tester.pumpAndSettle();

    // The new appliance is in the list (8 hours is the slider default)
    expect(find.text('Fan'), findsOneWidget);
    expect(find.text('75 W × 8 h'), findsOneWidget);
  });
}
