import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/provider/notes_provider.dart';

class EditScreen extends StatefulWidget {
  final int noteIndex;

  const EditScreen({super.key, required this.noteIndex});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    final note = context.read<NotesProvider>().notes[widget.noteIndex];
    titleController = TextEditingController(text: note.title);
    descriptionController = TextEditingController(text: note.description);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<NotesProvider>();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 24, 24),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 24, 24),
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.edit,
              color: isEditing ? Colors.grey : Colors.white,
              size: 28,
            ),
            onPressed: () {
              if (isEditing) {
                provider.updateNote(
                  widget.noteIndex,
                  titleController.text,
                  descriptionController.text,
                );
                Navigator.pop(context);
              } else {
                setState(() => isEditing = true);
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: titleController,
              enabled: isEditing,
              style: GoogleFonts.nunito(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              decoration: const InputDecoration(
                hintText: "Title",
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: TextField(
                controller: descriptionController,
                enabled: isEditing,
                maxLines: null,
                style: GoogleFonts.nunito(fontSize: 18, color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "Type Something...",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
