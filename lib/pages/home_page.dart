import 'package:flutter/material.dart';
import '../providers/notes_provider.dart';
import '../models/note.dart';
import 'package:provider/provider.dart';

class NotesListPage extends StatelessWidget {
  const NotesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Заметки')),

      body: ReorderableListView(
        onReorder: provider.reorder,
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          for (final note in provider.notes)
            ListTile(
              key: ValueKey(note.id),
              title: Text(note.title),
              subtitle: Text(note.content),
              trailing: const Icon(Icons.drag_handle),
              onTap: () => Navigator.pushNamed(
                context,
                '/edit',
                arguments: note,
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
