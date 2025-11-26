import 'package:flutter/material.dart';
import '../providers/notes_provider.dart';
import 'package:provider/provider.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});
  @override
  State<AddNotePage> createState() => _AddNotePageState();
}
class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавить заметку')),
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
                if (titleController.text.isEmpty) return;

                context.read<NotesProvider>().add(
                  titleController.text,
                  contentController.text,
                );
                Navigator.pop(context);
              },
              child: const Text('Сохранить'),
            )
          ],
        ),
      ),
    );
  }
}
