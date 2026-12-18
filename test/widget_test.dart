// import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_organizer/main.dart';

void main() {
  testWidgets('HomeScreen loads with navigation tabs', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const PersonalOrganizerApp());

    // Check if AppBar title is correct
    expect(find.text('Personal Organizer'), findsOneWidget);

    // Check if navigation tabs exist
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Expenses'), findsOneWidget);
    expect(find.text('Summary'), findsOneWidget);

    // Tap on 'Expenses' tab and check body updates
    await tester.tap(find.text('Expenses'));
    await tester.pump();
    expect(find.text('Expenses Page'), findsOneWidget);

    // Tap on 'Summary' tab and check body updates
    await tester.tap(find.text('Summary'));
    await tester.pump();
    expect(find.text('Summary Page'), findsOneWidget);

    // Tap back on 'Income' tab
    await tester.tap(find.text('Income'));
    await tester.pump();
    expect(find.text('Income Page'), findsOneWidget);
  });
}
