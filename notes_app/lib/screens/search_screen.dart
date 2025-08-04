import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/screens/edit_screen.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/constants/notes_color.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>().notes;

    final filteredNotes = notes
        .where(
          (note) =>
              note.title.toLowerCase().contains(query.toLowerCase()) ||
              note.description.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 24, 24),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 24, 24),
        title: TextField(
          autofocus: true,
          style: const TextStyle(color: Colors.white, fontSize: 18),
          decoration: InputDecoration(
            hintText: "Search notes...",
            hintStyle: GoogleFonts.nunito(color: Colors.grey, fontSize: 18),
            border: InputBorder.none,
          ),
          onChanged: (value) => setState(() => query = value),
        ),
      ),
      body: filteredNotes.isEmpty
          ? Center(
              child: Column(
                children: [Image.asset("assets/search_screen _image.png")],
              ),
            )
          : ListView.builder(
              itemCount: filteredNotes.length,
              itemBuilder: (context, index) {
                final note = filteredNotes[index];
                final originalIndex = notes.indexOf(note);
                final cardColor =
                    NoteColors.colors[index % NoteColors.colors.length];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditScreen(noteIndex: originalIndex),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
