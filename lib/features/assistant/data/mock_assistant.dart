import 'body_selection_model.dart';
import 'chat_message_model.dart';

/// ردود تجريبية لحد ما نربط الـ API الحقيقي.
/// TODO: استبدلي الكلاس ده بالـ Service الحقيقي للمساعد الذكي.
class MockAssistant {
  const MockAssistant._();

  static const bookTests = 'حجز التحاليل';
  static const _noFever = 'لا، مفيش حرارة';

  static const _emergencyKeywords = [
    'ألم شديد في الصدر',
    'ألم في الصدر',
    'صعوبة في التنفس',
    'ضيق في التنفس',
    'فقدان الوعي',
    'إغماء',
    'اغماء',
    'نزيف شديد',
  ];

  static bool isEmergency(String text) =>
      _emergencyKeywords.any((k) => text.contains(k));

  static ChatMessage greeting(BodySelection selection) {
    final areas = selection.areas;
    if (areas.isEmpty) {
      return ChatMessage.assistant(
          'أهلاً بك في ميديكسا. صف لي الأعراض التي تشعر بها وسأساعدك.');
    }

    final where = areas.join('، ');

    if (selection.hasSymptoms) {
      final what = selection.symptoms.join('، ');
      final safety = selection.hasRedFlag
          ? ' ولو الأعراض شديدة أو مفاجئة اتصل بالإسعاف (123) فوراً.'
          : '';
      return ChatMessage.assistant(
          'أهلاً بك في ميديكسا. لاحظت أنك حددت $where على المجسم وذكرت: $what. منذ متى بدأت هذه الأعراض؟$safety');
    }

    return ChatMessage.assistant(
        'أهلاً بك في ميديكسا. لاحظت أنك حددت $where على المجسم. صف لي ما تشعر به ومنذ متى بدأت الأعراض؟');
  }

  static ChatMessage reply(int turn) {
    switch (turn) {
      case 1:
        return ChatMessage.assistant(
            'هل بدأت في أي أدوية جديدة، أو تعاني من أنيميا أو تغيرات في الضغط؟');
      case 2:
        return ChatMessage.assistant(
          'ممكن يكون السبب تغير بسيط في ضغط الدم أو نقص في مؤشرات عامة زي صورة الدم.',
          tests: const ['صورة دم كاملة (CBC)', 'قياس ضغط الدم'],
          footer: 'هل في أي حرارة أو خفقان مع الدوخة؟',
        );
      default:
        return ChatMessage.assistant(
            'شكراً لتوضيحك. أنصحك بمراجعة الطبيب وإجراء التحاليل المقترحة، ولو ظهرت أعراض جديدة أخبرني فوراً.');
    }
  }

  static List<String> quickRepliesAfter(int turn) =>
      turn == 2 ? const [_noFever, bookTests] : const [];
}