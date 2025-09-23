import 'dart:async';
import 'package:notes_tracker/home_page.dart';
import 'package:notes_tracker/pages/notes_add.dart';
import 'package:notes_tracker/services/db/db_provider.dart';
import 'package:notes_tracker/services/notes_provider.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:provider/provider.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox("Notes");
  connectDb();
  runApp(
    ChangeNotifierProvider(
      create: (context) => NoteProvider(),
      child: NotesTracker(),
    ),
  );
}

class NotesTracker extends StatelessWidget {
  const NotesTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Notes",
      home: const SplashScreen(),
      routes: {"/add_notes": (context) => const NoteAdd()},
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.orange[600],
      child: Image.asset(
        "assets/images/app_icon.png"
      ),
    );
  }
}

