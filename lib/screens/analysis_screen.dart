import 'package:flutter/material.dart';
import '../utils/chat_parser.dart';
import '../utils/analyzers.dart';
import '../utils/advanced_analyzers.dart';

class AnalysisScreen extends StatefulWidget {
  final String rawChat;
  const AnalysisScreen({super.key, required this.rawChat});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  late AnalysisResult result;
  late List analyzers;

  @override
  void initState() {
    super.initState();
    final messages = ChatParser.parse(widget.rawChat);
    result = ChatAnalyzers.analyze(messages);
    analyzers = AdvancedAnalyzers.runAll(messages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text("Relationship Analytics",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),

            const SizedBox(height: 20),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _stat("Total Messages", result.totalMessages),
                _stat("You", result.youCount),
                _stat("Them", result.themCount),
                _stat("Emojis", result.emojiCount),
                _stat("Max Gap (min)", result.maxReplyGap),
              ],
            ),

            const SizedBox(height: 30),

            const Text("Message Trend", style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            _barGraph(result.messageLengths),

            const SizedBox(height: 30),

            const Text("Reply Gap Timeline", style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            _timeline(result.replyGaps),

            const SizedBox(height: 30),

            const Text("Insights", style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),

            ...analyzers.map((a) => _insightCard(a.title, a.value)),
          ],
        ),
      ),
    );
  }

  Widget _stat(String title, int value) {
    return Container(
      width: (MediaQuery.of(context).size.width - 60) / 2,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 6),
          Text(value.toString(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _barGraph(List<int> data) {
    final max = data.isEmpty ? 1 : data.reduce((a, b) => a > b ? a : b);
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.take(20).map((v) {
          final h = (v / max) * 100;
          return Container(
            width: 6,
            height: h,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _timeline(List<int> gaps) {
    final max = gaps.isEmpty ? 1 : gaps.reduce((a, b) => a > b ? a : b);
    return Column(
      children: gaps.take(10).map((g) {
        final w = (g / max) * 250;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          height: 10,
          width: w,
          decoration: BoxDecoration(
            color: Colors.deepPurpleAccent,
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }).toList(),
    );
  }

  Widget _insightCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
