import 'package:flutter/material.dart';

class LabModel {
  final String name;
  final String description;
  final double rating;
  final double distanceKm;
  final String area;
  final String tag;
  final IconData icon;

  const LabModel({
    required this.name,
    required this.description,
    required this.rating,
    required this.distanceKm,
    required this.area,
    required this.tag,
    required this.icon,
  });

  /// يبعد 1.8 كم • المنصورة
  String get distanceText =>
      'يبعد ${distanceKm.toStringAsFixed(1)} كم • $area';
}

// TODO: استبدليها ببيانات الـ API
const homeLabs = [
  LabModel(
    name: 'معامل المختبر (Al Mokhtabar)',
    description: 'معتمد لدى وزارة الصحة والتأمين الطبي',
    rating: 4.8,
    distanceKm: 1.8,
    area: 'المنصورة',
    tag: 'نتائج رقمية سريعة',
    icon: Icons.science_outlined,
  ),
  LabModel(
    name: 'معامل البرج (Al Borg)',
    description: 'شبكة فروع واسعة في الشرق الأوسط',
    rating: 4.9,
    distanceKm: 2.1,
    area: 'المنصورة',
    tag: 'سحب منزلي متاح',
    icon: Icons.description_outlined,
  ),
  LabModel(
    name: 'معامل ألفا (Alfa Lab)',
    description: 'أعلى معايير الدقة والسلامة المخبرية',
    rating: 4.7,
    distanceKm: 2.8,
    area: 'المنصورة',
    tag: 'حجز فوري',
    icon: Icons.shield_outlined,
  ),
];