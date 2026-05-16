import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list_app/main.dart';

void main() {
  testWidgets('empty task shows snackbar error', (tester) async {
    await tester.pumpWidget(const TodoListApp());

    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Task cannot be empty'), findsOneWidget);
  });

  testWidgets('can add, toggle, and clear done tasks', (tester) async {
    await tester.pumpWidget(const TodoListApp());

    await tester.enterText(find.byType(TextField), 'Read module notes');
    await tester.tap(find.text('Add'));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Practice debugging');
    await tester.tap(find.text('Add'));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Submit screenshots');
    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Read module notes'), findsOneWidget);
    expect(find.text('Practice debugging'), findsOneWidget);
    expect(find.text('Submit screenshots'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    final doneText = tester.widget<Text>(find.text('Read module notes'));
    expect(doneText.style?.decoration, TextDecoration.lineThrough);

    await tester.tap(find.text('Clear Done'));
    await tester.pump();

    expect(find.text('Read module notes'), findsNothing);
    expect(find.text('Practice debugging'), findsOneWidget);
    expect(find.text('Submit screenshots'), findsOneWidget);
  });
}
