import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../widgets/note_form_widget.dart';

class NoteFormScreen extends StatelessWidget {
  final Note? note;

  const NoteFormScreen({super.key, this.note});

  @override
  Widget build(BuildContext context) {
    final isEditing = note != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Note' : 'Create Note'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: NoteFormWidget(
          initialNote: note,
          onSave: (title, body) {
            final provider = context.read<NotesProvider>();
            if (isEditing) {
              provider.updateNote(note!.id, title, body);
            } else {
              provider.addNote(title, body);
            }
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }
}