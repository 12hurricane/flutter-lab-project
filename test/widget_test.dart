// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_contact_list/main.dart';

void main() {
  testWidgets('Add New Contact button exists and opens dialog', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyContactsApp());

    // Verify that the "Add New Contact" button exists.
    expect(find.text('Add New Contact'), findsOneWidget);

    // Tap the "Add New Contact" button and trigger a frame.
    await tester.tap(find.text('Add New Contact'));
    await tester.pumpAndSettle();

    // Verify that a dialog appears for adding a new contact.
    expect(find.byType(AlertDialog), findsOneWidget);

    // Optionally, you can fill in the dialog fields and confirm addition here.
    // Example (if TextFields are present with hints "Name" and "Phone"):
    // await tester.enterText(find.bySemanticsLabel('Name'), 'Test User');
    // await tester.enterText(find.bySemanticsLabel('Phone'), '123456789');
    // await tester.tap(find.text('Add'));
    // await tester.pumpAndSettle();

    // After adding, verify that the new contact appears in the list.
    // expect(find.text('Test User'), findsOneWidget);
  });
}
