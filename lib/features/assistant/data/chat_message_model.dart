class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;
  final List<String> tests;
  final String? footer;

  ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? time,
    this.tests = const [],
    this.footer,
  }) : time = time ?? DateTime.now();

  factory ChatMessage.user(String text) =>
      ChatMessage(text: text, isUser: true);

  factory ChatMessage.assistant(
    String text, {
    List<String> tests = const [],
    String? footer,
  }) =>
      ChatMessage(text: text, isUser: false, tests: tests, footer: footer);

  /// 10:24 ص
  String get timeText {
    final hour12 = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final suffix = time.hour < 12 ? 'ص' : 'م';
    return '$hour12:$minute $suffix';
  }
}