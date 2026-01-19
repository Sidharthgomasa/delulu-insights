import 'package:flutter/material.dart';

class GhostingWidget extends StatelessWidget {
  final double percentage;

  const GhostingWidget({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("👻", style: TextStyle(fontSize: 40)),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: percentage,
          minHeight: 8,
          backgroundColor: const Color(0xFFF2EAEA),
          valueColor:
              const AlwaysStoppedAnimation<Color>(Color(0xFFE6D9FF)),
          borderRadius: BorderRadius.circular(12),
        ),
        const SizedBox(height: 8),
        const Text(
          "Someone disappeared… and this chat never recovered 😭",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF8A8A8A),
          ),
        ),
      ],
    );
  }
}
