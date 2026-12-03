import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12_testing/models/note.dart';
import 'package:practice_12_testing/widgets/note_card.dart';

void main() {
  final longBody = 'A' * 65;
  final sampleNote = Note(
    id: '1',
    title: 'Meeting Notes',
    body: longBody,
    createdAt: DateTime(2026, 12, 3),
  );

  Widget createSubject({
    VoidCallback? onEdit,
    VoidCallback? onDelete,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: NoteCard(
          note: sampleNote,
          onEdit: onEdit ?? () {},
          onDelete: onDelete ?? () {},
        ),
      ),
    );
  }

  group('NoteCard tests', () {
    testWidgets('5. Displays title, 50-character preview, and formatted date',
        (tester) async {
      await tester.pumpWidget(createSubject());

      expect(find.text('Meeting Notes'), findsOneWidget);
      expect(find.text('A' * 50), findsOneWidget);
      expect(find.text(longBody), findsNothing);
      expect(find.text('03.12.2026'), findsOneWidget);
    });

    testWidgets('6. Long press opens bottom sheet with Edit and Delete options',
        (tester) async {
      bool editTapped = false;
      await tester.pumpWidget(createSubject(onEdit: () => editTapped = true));

      await tester.longPress(find.byType(NoteCard));
      await tester.pumpAndSettle();

      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      expect(find.byIcon(Icons.edit), findsOneWidget);
      expect(find.byIcon(Icons.delete), findsOneWidget);

      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      expect(editTapped, isTrue);
    });

    testWidgets('7. Swiping right shows delete confirmation dialog and cancels',
        (tester) async {
      bool deleteCalled = false;
      await tester.pumpWidget(
        createSubject(onDelete: () => deleteCalled = true),
      );

      await tester.drag(find.byType(NoteCard), const Offset(600, 0));
      await tester.pumpAndSettle();

      expect(find.text('Delete Note'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(deleteCalled, isFalse);
      expect(find.text('Meeting Notes'), findsOneWidget);
    });

    testWidgets('8. Swiping right and confirming calls onDelete callback',
        (tester) async {
      bool deleteCalled = false;
      await tester.pumpWidget(
        createSubject(onDelete: () => deleteCalled = true),
      );

      await tester.drag(find.byType(NoteCard), const Offset(600, 0));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();

      expect(deleteCalled, isTrue);
    });
  });
}