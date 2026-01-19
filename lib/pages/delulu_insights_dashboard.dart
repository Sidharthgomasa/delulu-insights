// lib/pages/dashboard/delulu_insights_dashboard.dart
// Full Data-Only Dashboard UI (no comments, only insights)

import 'package:flutter/material.dart';

class DeluluInsightsDashboard extends StatelessWidget {
  const DeluluInsightsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Delulu Insights Dashboard'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _scoreRow(),
            const SizedBox(height: 20),
            _gridMetrics(),
            const SizedBox(height: 20),
            _sectionTitle('Communication Balance'),
            _dataTable(['Initiation', 'Reply Time', 'Conversation Depth'], ['78% You / 22% Them', '3 min / 4 hr', '42%']),
            const SizedBox(height: 20),
            _sectionTitle('Emotional Signals'),
            _dataTable(['Compliments', 'Questions', 'Emoji Usage'], ['12%', '18%', '64%']),
            const SizedBox(height: 20),
            _sectionTitle('Engagement Pattern'),
            _dataTable(['Daily Consistency', 'Ghost Gaps', 'Weekend Activity'], ['35%', '4 days', 'Low']),
            const SizedBox(height: 20),
            _sectionTitle('Trend Graph'),
            _trendGraph(),
          ],
        ),
      ),
    );
  }

  Widget _scoreRow() => Row(
        children: const [
          _ScoreCard(title: 'Delulu Index', value: '78%'),
          _ScoreCard(title: 'Reciprocity', value: '34%'),
          _ScoreCard(title: 'Signal Strength', value: '41%'),
        ],
      );

  Widget _gridMetrics() => GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1.6,
        children: const [
          _MetricCard(title: 'Hope vs Reality', value: '72% / 28%'),
          _MetricCard(title: 'Attachment Ratio', value: '81%'),
          _MetricCard(title: 'Response Symmetry', value: '29%'),
          _MetricCard(title: 'Conversation Energy', value: '46%'),
        ],
      );

  Widget _sectionTitle(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      );

  Widget _dataTable(List<String> k, List<String> v) => Container(
        padding: const EdgeInsets.all(16),
        decoration: _glass(),
        child: Column(
          children: List.generate(k.length, (i) => _row(k[i], v[i])),
        ),
      );

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(k, style: const TextStyle(color: Colors.white70)),
          Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ]),
      );

  Widget _trendGraph() => Container(
        height: 180,
        decoration: _glass(),
        padding: const EdgeInsets.all(16),
        child: CustomPaint(painter: _LineGraphPainter()),
      );
}

class _ScoreCard extends StatelessWidget {
  final String title, value;
  const _ScoreCard({required this.title, required this.value});
  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.all(16),
          decoration: _glass(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          ]),
        ),
      );
}

class _MetricCard extends StatelessWidget {
  final String title, value;
  const _MetricCard({required this.title, required this.value});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(16),
        decoration: _glass(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ]),
      );
}

BoxDecoration _glass() => BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white.withOpacity(0.06),
      border: Border.all(color: Colors.white.withOpacity(0.15)),
    );

class _LineGraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..strokeWidth = 3..style = PaintingStyle.stroke..color = Colors.pink;
    final path = Path();
    final points = [
      Offset(0, size.height * .8),
      Offset(size.width * .25, size.height * .6),
      Offset(size.width * .5, size.height * .45),
      Offset(size.width * .75, size.height * .3),
      Offset(size.width, size.height * .4),
    ];
    path.moveTo(points.first.dx, points.first.dy);
    for (var p in points.skip(1)) path.lineTo(p.dx, p.dy);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Use:
// Navigator.push(context, MaterialPageRoute(builder: (_) => const DeluluInsightsDashboard()));
