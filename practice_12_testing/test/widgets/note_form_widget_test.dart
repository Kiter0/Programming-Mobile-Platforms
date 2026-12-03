import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12_testing/widgets/note_form_widget.dart';

void main() {
  Widget createSubject({void Function(String, String)? onSave}) {
    return MaterialApp(
      home: Scaffold(
        body: NoteFormWidget(
          onSave: onSave ?? (_, __) {},
        ),
      ),
    );
  }

  group('NoteFormWidget tests', () {
    testWidgets('1. Title field is required and shows error when empty',
        (tester) async {
      await tester.pumpWidget(createSubject());

      expect(find.text('Title is required'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('title_field')), 'My Note');
      await tester.pump();

      expect(find.text('Title is required'), findsNothing);
    });

    testWidgets('2. Body field requires minimum 10 characters', (tester) async {
      await tester.pumpWidget(createSubject());

      await tester.enterText(find.byKey(const Key('body_field')), 'Short');
      await tester.pump();

      expect(find.text('Body must be at least 10 characters'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('body_field')),
        'Valid body text with 10+ chars',
      );
      await tester.pump();

      expect(find.text('Body must be at least 10 characters'), findsNothing);
    });

    testWidgets('3. Save button is enabled only when form data is valid',
        (tester) async {
      bool saved = false;
      await tester.pumpWidget(createSubject(onSave: (_, __) => saved = true));

      final saveButtonFinder = find.byKey(const Key('save_button'));
      ElevatedButton button = tester.widget(saveButtonFinder);
      expect(button.onPressed, isNull);

      await tester.enterText(find.byKey(const Key('title_field')), 'Title');
      await tester.enterText(
        find.byKey(const Key('body_field')),
        'Valid body text',
      );
      await tester.pump();

      button = tester.widget(saveButtonFinder);
      expect(button.onPressed, isNotNull);

      await tester.tap(saveButtonFinder);
      expect(saved, isTrue);
    });

    testWidgets('4. Character counter displays exact body character count',
        (tester) async {
      await tester.pumpWidget(createSubject());

      expect(find.byKey(const Key('body_char_counter')), findsOneWidget);
      expect(find.text('0 characters'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('body_field')), 'Hello');
      await tester.pump();

      expect(find.text('5 characters'), findsOneWidget);
    });
  });
}