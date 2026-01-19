import 'chat_parser.dart';
import 'analyzer_models.dart';

class AdvancedAnalyzers {
  static List<AnalyzerItem> runAll(List<ChatMessage> msgs) {
    return [
      _doubleText(msgs),
      _dryReplies(msgs),
      _lateNight(msgs),
      _goodMorning(msgs),
      _ghosting(msgs),
      _overthinking(msgs),
      _effortBalance(msgs),
      _attachment(msgs),
      _moodSwings(msgs),
      _hopeVsReality(msgs),
      _breadcrumbing(msgs),
      _situationship(msgs),
      _energyMismatch(msgs),
      _clownMoments(msgs),
      _emotionalPeaks(msgs),
      _replySpeed(msgs),
      _paragraphCount(msgs),
      _whoInitiates(msgs),
      _weekendActivity(msgs),
      _consistency(msgs),
      _replyRatio(msgs),
      _shortReplies(msgs),
      _longSilences(msgs),
      _conversationStarts(msgs),
      _conversationEnds(msgs),
    ];
  }

  static AnalyzerItem _doubleText(List<ChatMessage> m) {
    int count = 0;
    for (int i = 1; i < m.length; i++) {
      if (m[i].sender == m[i - 1].sender) count++;
    }
    return AnalyzerItem(title: "Double Texts", value: count.toString());
  }

  static AnalyzerItem _dryReplies(List<ChatMessage> m) {
    int dry = m.where((e) => e.message.length < 4).length;
    return AnalyzerItem(title: "Dry Replies", value: dry.toString());
  }

  static AnalyzerItem _lateNight(List<ChatMessage> m) {
    int late = m.where((e) => e.time.hour >= 22).length;
    return AnalyzerItem(title: "Late Night Messages", value: late.toString());
  }

  static AnalyzerItem _goodMorning(List<ChatMessage> m) {
    int count = m.where((e) =>
        e.message.toLowerCase().contains("good morning") ||
        e.message.toLowerCase().contains("good night")).length;
    return AnalyzerItem(title: "Good Morning / Night", value: count.toString());
  }

  static AnalyzerItem _ghosting(List<ChatMessage> m) {
    int g = 0;
    for (int i = 1; i < m.length; i++) {
      if (m[i].time.difference(m[i - 1].time).inHours > 24) g++;
    }
    return AnalyzerItem(title: "Ghosting Events", value: g.toString());
  }

  static AnalyzerItem _overthinking(List<ChatMessage> m) {
    int longMsgs = m.where((e) => e.message.length > 120).length;
    return AnalyzerItem(title: "Overthinking Messages", value: longMsgs.toString());
  }

  static AnalyzerItem _effortBalance(List<ChatMessage> m) {
    int you = m.where((e) => e.sender.toLowerCase().contains("sidharth")).length;
    int them = m.length - you;
    return AnalyzerItem(title: "Effort Balance", value: "$you vs $them");
  }

  static AnalyzerItem _attachment(List<ChatMessage> m) {
    int score = (m.length * 0.7).toInt();
    return AnalyzerItem(title: "Attachment Index", value: score.toString());
  }

  static AnalyzerItem _moodSwings(List<ChatMessage> m) {
    int swings = m.where((e) => e.message.contains("!") || e.message.contains("?")).length;
    return AnalyzerItem(title: "Mood Swings", value: swings.toString());
  }

  static AnalyzerItem _hopeVsReality(List<ChatMessage> m) {
    int you = m.where((e) => e.sender.toLowerCase().contains("sidharth")).length;
    int them = m.length - you;
    String result = you > them ? "Mismatch" : "Balanced";
    return AnalyzerItem(title: "Hope vs Reality", value: result);
  }

  static AnalyzerItem _breadcrumbing(List<ChatMessage> m) {
    int crumbs = m.where((e) => e.message.length < 10).length;
    return AnalyzerItem(title: "Breadcrumbing", value: crumbs > 5 ? "Detected" : "Low");
  }

  static AnalyzerItem _situationship(List<ChatMessage> m) {
    bool unclear = m.where((e) => e.message.toLowerCase().contains("maybe")).isNotEmpty;
    return AnalyzerItem(title: "Situationship Probability", value: unclear ? "High" : "Low");
  }

  static AnalyzerItem _energyMismatch(List<ChatMessage> m) {
    int emojis = m.where((e) => e.message.contains("😂") || e.message.contains("❤️")).length;
    return AnalyzerItem(title: "Energy Mismatch", value: emojis > 10 ? "Yes" : "No");
  }

  static AnalyzerItem _clownMoments(List<ChatMessage> m) {
    int clown = m.where((e) => e.message.contains("😂")).length;
    return AnalyzerItem(title: "Clown Moments", value: clown.toString());
  }

  static AnalyzerItem _emotionalPeaks(List<ChatMessage> m) {
    int peaks = m.where((e) => e.message.contains("!") && e.message.length > 20).length;
    return AnalyzerItem(title: "Emotional Peaks", value: peaks.toString());
  }

  static AnalyzerItem _replySpeed(List<ChatMessage> m) {
    if (m.length < 2) return AnalyzerItem(title: "Reply Speed", value: "N/A");
    int total = 0;
    for (int i = 1; i < m.length; i++) {
      total += m[i].time.difference(m[i - 1].time).inMinutes;
    }
    int avg = total ~/ (m.length - 1);
    return AnalyzerItem(title: "Reply Speed (avg min)", value: avg.toString());
  }

  static AnalyzerItem _paragraphCount(List<ChatMessage> m) {
    int count = m.where((e) => e.message.length > 150).length;
    return AnalyzerItem(title: "Paragraph Messages", value: count.toString());
  }

  static AnalyzerItem _whoInitiates(List<ChatMessage> m) {
    if (m.isEmpty) return AnalyzerItem(title: "Who Initiates", value: "N/A");
    return AnalyzerItem(title: "Who Initiates", value: m.first.sender);
  }

  static AnalyzerItem _weekendActivity(List<ChatMessage> m) {
    int weekends = m.where((e) => e.time.weekday >= 6).length;
    return AnalyzerItem(title: "Weekend Messages", value: weekends.toString());
  }

  static AnalyzerItem _consistency(List<ChatMessage> m) {
    int longGaps = 0;
    for (int i = 1; i < m.length; i++) {
      if (m[i].time.difference(m[i - 1].time).inHours > 12) longGaps++;
    }
    return AnalyzerItem(title: "Consistency", value: longGaps > 5 ? "On-Off" : "Stable");
  }

  static AnalyzerItem _replyRatio(List<ChatMessage> m) {
    int you = m.where((e) => e.sender.toLowerCase().contains("sidharth")).length;
    int them = m.length - you;
    return AnalyzerItem(title: "Reply Ratio", value: "$you : $them");
  }

  static AnalyzerItem _shortReplies(List<ChatMessage> m) {
    int short = m.where((e) => e.message.length < 10).length;
    return AnalyzerItem(title: "Short Replies", value: short.toString());
  }

  static AnalyzerItem _longSilences(List<ChatMessage> m) {
    int l = 0;
    for (int i = 1; i < m.length; i++) {
      if (m[i].time.difference(m[i - 1].time).inMinutes > 300) l++;
    }
    return AnalyzerItem(title: "Long Silences", value: l.toString());
  }

  static AnalyzerItem _conversationStarts(List<ChatMessage> m) {
    if (m.isEmpty) return AnalyzerItem(title: "Conversation Starts", value: "N/A");
    return AnalyzerItem(title: "Conversation Starts", value: m.first.sender);
  }

  static AnalyzerItem _conversationEnds(List<ChatMessage> m) {
    if (m.isEmpty) return AnalyzerItem(title: "Conversation Ends", value: "N/A");
    return AnalyzerItem(title: "Conversation Ends", value: m.last.sender);
  }
}
