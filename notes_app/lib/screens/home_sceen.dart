import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/screens/notes_card.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:notes_app/screens/title_description_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>().notes;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 24, 24),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 24, 24),
        title: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            "Notes",
            style: GoogleFonts.nunito(
              fontSize: 43,
              fontWeight: FontWeight.w400,
              color: Colors.white,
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
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SearchScreen()),
                      );
                    },
                    icon: const Icon(Icons.search, color: Colors.white),
                  ),
                ),

                const SizedBox(width: 25),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.info_outline, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: notes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/home_screen_image.png"),
                  const SizedBox(height: 10),
                  Text(
                    "Create your first note!",
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            )
          : const NotesCard(),
      floatingActionButton: SizedBox(
        height: 70,
        width: 70,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                blurRadius: 15,
                spreadRadius: 2,
                offset: Offset(-5, 0),
              ),
            ],
          ),
          child: FloatingActionButton(
            backgroundColor: const Color.fromARGB(255, 25, 24, 24),

            shape: const CircleBorder(),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const TitleDescriptionScreen(),
                ),
              );
            },
            child: const Icon(Icons.add, color: Colors.white, size: 40),
          ),
        ),
      ),
    );
  }
}
