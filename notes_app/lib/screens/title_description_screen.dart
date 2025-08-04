import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class TitleDescriptionScreen extends StatefulWidget {
  final int? editIndex;
  const TitleDescriptionScreen({super.key, this.editIndex});

  @override
  State createState() => _TitleDescriptionScreenState();
}

class _TitleDescriptionScreenState extends State<TitleDescriptionScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.editIndex != null) {
      final note = context.read<NotesProvider>().notes[widget.editIndex!];
      titleController.text = note.title;
      descriptionController.text = note.description;
    }
  }

  void _showSaveDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color.fromARGB(255, 56, 54, 54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Column(
          children: [
            const Icon(Icons.info, color: Colors.grey),
            const SizedBox(height: 20),
            Text(
              "Save changes?",
              style: GoogleFonts.nunito(fontSize: 23, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    backgroundColor: Colors.red,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },

                  child: Text(
                    "Discard",
                    style: GoogleFonts.nunito(color: Colors.white),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    backgroundColor: const Color.fromRGBO(48, 190, 113, 1),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _saveNote();
                  },
                  child: Text(
                    "Save",
                    style: GoogleFonts.nunito(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _saveNote() {
    if (titleController.text.trim().isEmpty) return;

    final provider = context.read<NotesProvider>();
    if (widget.editIndex == null) {
      provider.addNote(
        titleController.text.trim(),
        descriptionController.text.trim(),
      );
    } else {
      provider.updateNote(
        widget.editIndex!,
        titleController.text.trim(),
        descriptionController.text.trim(),
      );
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 24, 24),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 24, 24),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(15),
            ),
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.chevron_left, color: Colors.white),
            ),
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 25),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.visibility_outlined,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 25),

                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    onPressed: _showSaveDialog,
                    icon: const Icon(Icons.save, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              style: const TextStyle(color: Colors.white, fontSize: 24),
              decoration: InputDecoration(
                hintText: "Title",
                hintStyle: GoogleFonts.nunito(
                  fontSize: 48,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
                border: InputBorder.none,
              ),
            ),
            TextField(
              controller: descriptionController,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              maxLines: null,
              decoration: InputDecoration(
                hintText: "Type something...",
                hintStyle: GoogleFonts.nunito(
                  fontSize: 23,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
