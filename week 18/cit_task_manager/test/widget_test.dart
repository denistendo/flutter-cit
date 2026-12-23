// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:cit_task_manager/task_store.dart';
import 'package:cit_task_manager/task_bloc.dart';
import 'package:cit_task_manager/task_flow.dart';
import 'package:cit_task_manager/trainee_sign_up_form.dart';

void main() {
  testWidgets('TaskStore updates pending count and detail toggle', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TaskStore(),
        child: const MaterialApp(home: TaskDetailScreen(id: '1')),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(find.text('Pay school fees'), findsOneWidget);
  });

  testWidgets('Unknown task route shows Task not found', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TaskStore(),
        child: const MaterialApp(home: TaskDetailScreen(id: '99')),
      ),
    );

    expect(find.text('Task not found'), findsOneWidget);
  });

  test('TaskRemoved emits a state without the removed task', () async {
    final bloc = TaskBloc();
    final states = <List<TaskBlocTask>>[];
    final subscription = bloc.stream.listen(states.add);

    bloc.add(TaskRemoved(1));
    await Future<void>.delayed(Duration.zero);

    expect(states.single, isEmpty);
    await subscription.cancel();
    await bloc.close();
  });

  testWidgets('Trainee form rejects invalid fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: TraineeSignUpForm()));

    await tester.enterText(find.byType(TextFormField).at(0), 'Jo');
    await tester.enterText(find.byType(TextFormField).at(1), '123');
    await tester.enterText(find.byType(TextFormField).at(2), '123');
    await tester.tap(find.text('Submit'));
    await tester.pump();

    expect(find.text('Use at least 3 characters'), findsOneWidget);
    expect(find.text('Must be exactly 7 digits'), findsOneWidget);
    expect(find.text('Must start with 07 and have 10 digits'), findsOneWidget);
  });
}
