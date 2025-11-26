import 'package:flutter/material.dart';
import '../models/note.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> _notes = [];
  int _counter = 0;
  List<Note> get notes => _notes;

  void add(String title, String content) {
    _notes.add(
      Note(
        id: (_counter++).toString(),
        title: title,
        content: content,
      ),
    );
    notifyListeners();
  }

  void update(String id, String title, String content) {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notes[index] = Note(id: id, title: title, content: content);
      notifyListeners();
    }
  }

  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;

    final item = _notes.removeAt(oldIndex);
    _notes.insert(newIndex, item);

    notifyListeners();
  }
}
