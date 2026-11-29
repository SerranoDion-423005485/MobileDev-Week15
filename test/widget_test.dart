// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:week15_navigation_forms/main.dart';

void main() {
  testWidgets('Registration form displays correctly', (
    WidgetTester tester,
  ) async {
    // Launch the Week 15 application.
    await tester.pumpWidget(const Week15App());

    // Check that both form fields and the Submit button appear.
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);

    // Submit the empty form.
    await tester.tap(find.text('Submit'));
    await tester.pump();

    // Check that validation errors appear.
    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Please enter your email address.'), findsOneWidget);
  });
}
