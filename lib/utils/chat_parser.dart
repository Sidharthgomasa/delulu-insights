class ChatMessage {
  final String sender;
  final String message;
  final DateTime time;

  ChatMessage({required this.sender, required this.message, required this.time});
}

class ChatParser {
  static List<ChatMessage> parse(String rawText) {
    final lines = rawText.split('\n');
    final List<ChatMessage> messages = [];

    final regex = RegExp(
      r'^(\d{1,2}/\d{1,2}/\d{2,4}),\s(\d{1,2}:\d{2})\s?(am|pm)?\s?-\s(.+?):\s(.*)$',
      caseSensitive: false,
    );

    for (var line in lines) {
      final clean = line.replaceAll('\u202f', ' ').trim();
      final match = regex.firstMatch(clean);

      if (match != null) {
        final datePart = match.group(1)!;
        final timePart = match.group(2)!;
        final ampm = match.group(3);
        final sender = match.group(4)!;
        final message = match.group(5)!;

        final d = datePart.split('/');
        final t = timePart.split(':');

        int hour = int.parse(t[0]);
        final minute = int.parse(t[1]);

        if (ampm != null) {
          if (ampm.toLowerCase() == 'pm' && hour < 12) hour += 12;
          if (ampm.toLowerCase() == 'am' && hour == 12) hour = 0;
        }

        final date = DateTime(
          int.parse(d[2]),
          int.parse(d[1]),
          int.parse(d[0]),
          hour,
          minute,
        );

        messages.add(ChatMessage(
          sender: sender.trim(),
          message: message.trim(),
          time: date,
        ));
      }
    }
    return messages;
  }
}
