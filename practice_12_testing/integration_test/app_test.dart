import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:practice_12_testing/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full user flow: create, edit, and delete note', (tester) async {
    // 1. Запустити додаток
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('No notes yet'), findsOneWidget);

    // 2. Створити нотатку
    await tester.tap(find.byKey(const Key('add_note_fab')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('title_field')), 'Work Plan');
    await tester.enterText(
      find.byKey(const Key('body_field')),
      'Complete Flutter widget and integration tests.',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('save_button')));
    await tester.pumpAndSettle();

    expect(find.text('Work Plan'), findsOneWidget);
    expect(find.text('No notes yet'), findsNothing);

    // 3. Редагувати нотатку
    await tester.longPress(find.text('Work Plan'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('title_field')),
      'Updated Work Plan',
    );
    await tester.enterText(
      find.byKey(const Key('body_field')),
      'Updated note content with more than 10 characters.',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('save_button')));
    await tester.pumpAndSettle();

    // 4. Перевірити зміни
    expect(find.text('Updated Work Plan'), findsOneWidget);
    expect(find.text('Work Plan'), findsNothing);

    // 5. Видалити нотатку свайпом вправо + підтвердження
    await tester.drag(find.text('Updated Work Plan'), const Offset(600, 0));
    await tester.pumpAndSettle();

    expect(find.text('Delete Note'), findsOneWidget);
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    // 6. Переконатись, що список порожній
    expect(find.text('Updated Work Plan'), findsNothing);
    expect(find.text('No notes yet'), findsOneWidget);
  });
}