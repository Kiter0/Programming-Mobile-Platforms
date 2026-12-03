import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:practice_12_testing/providers/notes_provider.dart';
import 'package:practice_12_testing/screens/note_list_screen.dart';
import 'package:practice_12_testing/widgets/note_form_widget.dart';

void main() {
  Widget createSubject(NotesProvider provider) {
    return ChangeNotifierProvider<NotesProvider>.value(
      value: provider,
      child: const MaterialApp(
        home: NoteListScreen(),
      ),
    );
  }

  group('NoteListScreen tests', () {
    testWidgets('9. Shows EmptyState when there are no notes', (tester) async {
      final provider = NotesProvider();
      await tester.pumpWidget(createSubject(provider));

      expect(find.byKey(const Key('empty_state')), findsOneWidget);
      expect(find.text('No notes yet'), findsOneWidget);
      expect(find.byIcon(Icons.note_alt_outlined), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('10. Displays ListTile items with title and preview when notes exist',
        (tester) async {
      final provider = NotesProvider();
      provider.addNote('First Note', 'First note body text content');
      provider.addNote('Second Note', 'Second note body text content');

      await tester.pumpWidget(createSubject(provider));

      expect(find.byKey(const Key('empty_state')), findsNothing);
      expect(find.byType(ListTile), findsNWidgets(2));
      expect(find.text('First Note'), findsOneWidget);
      expect(find.text('First note body text content'), findsOneWidget);
      expect(find.text('Second Note'), findsOneWidget);
    });

    testWidgets('11. FloatingActionButton is present on screen', (tester) async {
      final provider = NotesProvider();
      await tester.pumpWidget(createSubject(provider));

      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byKey(const Key('add_note_fab')), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('12. Tapping FAB navigates to NoteFormScreen', (tester) async {
      final provider = NotesProvider();
      await tester.pumpWidget(createSubject(provider));

      await tester.tap(find.byKey(const Key('add_note_fab')));
      await tester.pumpAndSettle();

      expect(find.byType(NoteFormWidget), findsOneWidget);
      expect(find.text('Create Note'), findsOneWidget);
    });
  });
}