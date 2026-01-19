import 'package:flutter/material.dart';

class DeluluMeter extends StatelessWidget {
  final double percentage;
  final String text;

  const DeluluMeter({
    super.key,
    required this.percentage,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 140,
          width: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: percentage,
                strokeWidth: 10,
                backgroundColor: const Color(0xFFF2EAEA),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFFF6C1CC)),
              ),
              Text(
                "${(percentage * 100).toInt()}%",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF3A3A3A),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF8A8A8A),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
