// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cit_tasks/main.dart';

void main() {
  testWidgets('Task list can add a task', (WidgetTester tester) async {
    await tester.pumpWidget(const CitTasksApp());

    expect(find.text('My Tasks (1 left)'), findsOneWidget);
    expect(find.text('Pay school fees'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Buy textbooks');
    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('My Tasks (2 left)'), findsOneWidget);
    expect(find.text('Buy textbooks'), findsOneWidget);
  });
}
