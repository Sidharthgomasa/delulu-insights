import 'chat_parser.dart';

class AnalysisResult {
  final int totalMessages;
  final int youCount;
  final int themCount;
  final int emojiCount;
  final int maxReplyGap;
  final double deluluScore;
  final List<int> messageLengths;
  final List<int> replyGaps;

  AnalysisResult({
    required this.totalMessages,
    required this.youCount,
    required this.themCount,
    required this.emojiCount,
    required this.maxReplyGap,
    required this.deluluScore,
    required this.messageLengths,
    required this.replyGaps,
  });
}

class ChatAnalyzers {
  static AnalysisResult analyze(List<ChatMessage> messages) {
    int you = 0, them = 0, emojis = 0, maxGap = 0;
    final lengths = <int>[];
    final gaps = <int>[];

    for (int i = 0; i < messages.length; i++) {
      final m = messages[i];
      lengths.add(m.message.length);
      emojis += _countEmojis(m.message);

      if (m.sender.toLowerCase().contains("sidharth")) {
        you++;
      } else {
        them++;
      }

      if (i > 0) {
        final gap = m.time.difference(messages[i - 1].time).inMinutes;
        gaps.add(gap);
        if (gap > maxGap) maxGap = gap;
      }
    }

    final double delulu = you == 0 ? 0.0 : (you / (you + them)) * 100.0;

    return AnalysisResult(
      totalMessages: messages.length,
      youCount: you,
      themCount: them,
      emojiCount: emojis,
      maxReplyGap: maxGap,
      deluluScore: delulu,
      messageLengths: lengths,
      replyGaps: gaps,
    );
  }

  static int _countEmojis(String text) {
    final emojiRegex = RegExp(
      r'[\u{1F300}-\u{1F6FF}|\u{1F900}-\u{1F9FF}|\u{1F1E6}-\u{1F1FF}]',
      unicode: true,
    );
    return emojiRegex.allMatches(text).length;
  }
}
