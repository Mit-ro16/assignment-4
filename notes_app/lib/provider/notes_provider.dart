import 'package:flutter/material.dart';

import 'package:notes_app/model/note_model.dart';

class NotesProvider extends ChangeNotifier {
  final List<NotesModel> _notes = [];

  List<NotesModel> get notes => _notes;

  void addNote(String title, String description) {
    _notes.add(NotesModel(title: title, description: description));
    notifyListeners();
  }

  void updateNote(int index, String title, String description) {
    _notes[index] = NotesModel(title: title, description: description);
    notifyListeners();
  }

  void deleteNote(int index) {
    _notes.removeAt(index);
    notifyListeners();
  }
}
