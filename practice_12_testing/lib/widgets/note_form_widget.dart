import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteFormWidget extends StatefulWidget {
  final Note? initialNote;
  final void Function(String title, String body) onSave;

  const NoteFormWidget({
    super.key,
    this.initialNote,
    required this.onSave,
  });

  @override
  State<NoteFormWidget> createState() => _NoteFormWidgetState();
}

class _NoteFormWidgetState extends State<NoteFormWidget> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.initialNote?.title ?? '',
    );
    _bodyController = TextEditingController(
      text: widget.initialNote?.body ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  bool get _isTitleValid => _titleController.text.trim().isNotEmpty;
  bool get _isBodyValid => _bodyController.text.trim().length >= 10;
  bool get _isFormValid => _isTitleValid && _isBodyValid;

  void _submit() {
    if (_isFormValid) {
      widget.onSave(_titleController.text, _bodyController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bodyLength = _bodyController.text.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          key: const Key('title_field'),
          controller: _titleController,
          decoration: InputDecoration(
            labelText: 'Title',
            border: const OutlineInputBorder(),
            errorText: _isTitleValid ? null : 'Title is required',
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        TextField(
          key: const Key('body_field'),
          controller: _bodyController,
          maxLines: 5,
          decoration: InputDecoration(
            labelText: 'Body',
            alignLabelWithHint: true,
            border: const OutlineInputBorder(),
            errorText: _isBodyValid
                ? null
                : 'Body must be at least 10 characters',
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '$bodyLength characters',
            key: const Key('body_char_counter'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          key: const Key('save_button'),
          onPressed: _isFormValid ? _submit : null,
          icon: const Icon(Icons.save),
          label: const Text('Save'),
        ),
      ],
    );
  }
}