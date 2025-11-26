import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';

class EditNotePage extends StatefulWidget {
  final Note note;

  const EditNotePage({super.key, required this.note});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}
class _EditNotePageState extends State<EditNotePage> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.note.title);
    contentController = TextEditingController(text: widget.note.content);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Изменить заметку')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Заголовок',
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: contentController,
              decoration: const InputDecoration(
                labelText: 'Текст заметки',
              ),
              maxLines: 5,
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                context.read<NotesProvider>().update(
                  widget.note.id,
                  titleController.text,
                  contentController.text,
                );

                Navigator.pop(context);
              },
              child: const Text('Сохранить изменения'),
            ),
          ],
        ),
      ),
    );
  }
}
