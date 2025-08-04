import 'package:flutter/material.dart';
import 'package:notes_app/screens/home_sceen.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/provider/notes_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NotesProvider(),
      child: MaterialApp(home: HomeScreen(), debugShowCheckedModeBanner: false),
    );
  }
}
