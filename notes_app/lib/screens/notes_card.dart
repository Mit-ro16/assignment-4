import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/constants/notes_color.dart';
import 'package:notes_app/screens/edit_screen.dart';

class NotesCard extends StatefulWidget {
  const NotesCard({super.key});

  @override
  State<NotesCard> createState() => _NotesCardState();
}

class _NotesCardState extends State<NotesCard> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>().notes;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 24, 24),

      body: Column(
        children: [
          const SizedBox(height: 20),

          Expanded(
            child: notes.isEmpty
                ? Center(
                    child: Text(
                      "Create your first note!",
                      style: GoogleFonts.nunito(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      final note = notes[index];
                      final cardColor =
                          NoteColors.colors[index % NoteColors.colors.length];

                      final isDeleting = selectedIndex == index;

                      return GestureDetector(
                        onLongPress: () =>
                            setState(() => selectedIndex = index),
                        onTap: () {
                          if (selectedIndex != null) {
                            setState(() => selectedIndex = null);
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditScreen(noteIndex: index),
                              ),
                            );
                          }
                        },
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Card(
                                  color: isDeleting ? Colors.red : cardColor,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.all(20),
                                    width: double.infinity,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          note.title,
                                          style: GoogleFonts.nunito(
                                            color: Colors.black,
                                            fontSize: 25,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        const SizedBox(height: 15),
                                      ],
                                    ),
                                  ),
                                ),

                                if (isDeleting)
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                                    onPressed: () {
                                      context.read<NotesProvider>().deleteNote(
                                        index,
                                      );
                                      setState(() => selectedIndex = null);
                                    },
                                  ),
                              ],
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
