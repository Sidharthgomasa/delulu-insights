import 'package:flutter/material.dart';

class StreakWidget extends StatelessWidget {
  final int days;

  const StreakWidget({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("🔥", style: TextStyle(fontSize: 40)),
        const SizedBox(height: 6),
        Text(
          "$days days streak",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF3A3A3A),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "This streak shows effort… the pure kind 🥺",
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF8A8A8A),
          ),
        ),
      ],
    );
  }
}
