// lib/pages/delulu_meter/delulu_meter_screen.dart
// Ultra‑polished Gen‑Z UI for Delulu Meter 2.0 🚀

import 'dart:math';
import 'package:flutter/material.dart';

class DeluluMeterScreen extends StatefulWidget {
  const DeluluMeterScreen({super.key});

  @override
  State<DeluluMeterScreen> createState() => _DeluluMeterScreenState();
}

class _DeluluMeterScreenState extends State<DeluluMeterScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  int deluluLevel = 0;
  final Random _rand = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void calculateDelulu() {
    setState(() {
      deluluLevel = 40 + _rand.nextInt(60); // 40‑100% drama only 😈
    });
    _controller.forward(from: 0);
  }

  String getStatus() {
    if (deluluLevel < 55) return "Slightly Delulu 😌";
    if (deluluLevel < 70) return "Medium Delulu 🤔";
    if (deluluLevel < 85) return "High Delulu 😳";
    return "Extreme Delulu 🔥";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Delulu Meter 2.0",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Measure your delusion level before texting your crush 😭",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 30),

                _glassCard(
                  title: "Hope vs Reality",
                  icon: Icons.favorite_border,
                  value: "${_rand.nextInt(100)}% Hope",
                ),
                const SizedBox(height: 16),
                _glassCard(
                  title: "Ghosting Risk",
                  icon: Icons.visibility_off,
                  value: "${_rand.nextInt(100)}% Risk",
                ),
                const SizedBox(height: 16),
                _glassCard(
                  title: "Crush Probability",
                  icon: Icons.favorite,
                  value: "${_rand.nextInt(100)}% Chance",
                ),

                const Spacer(),

                Center(
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOutBack,
                        height: 140,
                        width: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(colors: [Colors.pink, Colors.purple]),
                          boxShadow: [
                            BoxShadow(color: Colors.pink.withOpacity(0.4), blurRadius: 30, spreadRadius: 5),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            deluluLevel == 0 ? "?%" : "$deluluLevel%",
                            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        deluluLevel == 0 ? "Tap to calculate" : getStatus(),
                        style: const TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: calculateDelulu,
                    child: const Text("Calculate My Delulu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _glassCard({required String title, required IconData icon, required String value}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.06),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [Colors.pink, Colors.purple]),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(color: Colors.white70)),
            ],
          )
        ],
      ),
    );
  }
}

// HOW TO USE:
// 1. Create folder: lib/pages/delulu_meter/
// 2. Add this file as delulu_meter_screen.dart
// 3. Navigate using:
// Navigator.push(context, MaterialPageRoute(builder: (_) => const DeluluMeterScreen()));
