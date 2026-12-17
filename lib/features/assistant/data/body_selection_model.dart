import 'body_symptoms.dart';

/// اللي المستخدم اختاره من المجسم (بيتبعت لشاشة الشات)
class BodySelection {
  final List<String> areas;
  final List<String> symptoms;

  const BodySelection({this.areas = const [], this.symptoms = const []});

  bool get hasSymptoms => symptoms.isNotEmpty;

  bool get hasRedFlag => symptoms.any(BodySymptoms.redFlags.contains);
}