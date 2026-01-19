import 'dart:async';
import 'package:flutter/material.dart';
import 'analysis_screen.dart';

class LoadingScreen extends StatefulWidget {
  final String rawChat;

  const LoadingScreen({super.key, required this.rawChat});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final lines = [
    "Reading emotional patterns… 🥺",
    "Detecting attachment… 💔",
    "Measuring effort imbalance… 😭",
    "Preparing insights… 💗",
  ];

  int index = 0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(milliseconds: 1200), (timer) {
      if (index < lines.length - 1) {
        setState(() => index++);
      } else {
        timer.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => AnalysisScreen(rawChat: widget.rawChat),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("🥺", style: TextStyle(fontSize: 64)),
            const SizedBox(height: 20),
            Text(lines[index], style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
