import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled/pages/home_page.dart';

import 'providers/notes_provider.dart';
import 'pages/add_note_page.dart';
import 'pages/edit_note_page.dart';
import 'models/note.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => NotesProvider(),
      child: const NotesApp(),
    ),
  );
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const NotesListPage());

          case '/add':
            return MaterialPageRoute(builder: (_) => const AddNotePage());

          case '/edit':
            final note = settings.arguments as Note;
            return MaterialPageRoute(
              builder: (_) => EditNotePage(note: note),
            );

        }
        return null;
      },
    );
  }
}
