import 'package:flutter/material.dart';

class BookingLab {
  final String id;
  final String name;
  final String englishName;
  final String description;
  final double rating;
  final double distanceKm;
  final String area;
  final IconData icon;
  final bool openToday;
  final bool homeVisit;
  final bool accredited;
  final List<String> highlights;

  const BookingLab({
    required this.id,
    required this.name,
    required this.englishName,
    required this.description,
    required this.rating,
    required this.distanceKm,
    required this.area,
    required this.icon,
    this.openToday = true,
    this.homeVisit = false,
    this.accredited = false,
    this.highlights = const [],
  });

  /// معامل المختبر (Al Mokhtabar)
  String get fullName => '$name ($englishName)';

  /// معمل المختبر (بالمفرد، زي شاشات الحجز)
  String get singularName => name.replaceFirst('معامل', 'معمل');

  String get distanceText => distanceKm.toStringAsFixed(1);

  List<String> get tags => [
        ...highlights,
        if (homeVisit) 'سحب منزلي متاح',
      ];
}

// TODO: استبدليها ببيانات الـ API
const bookingLabs = [
  BookingLab(
    id: 'mokhtabar',
    name: 'معامل المختبر',
    englishName: 'Al Mokhtabar',
    description: 'معتمد لدى وزارة الصحة والتأمين الطبي',
    rating: 4.8,
    distanceKm: 1.8,
    area: 'المنصورة',
    icon: Icons.science_outlined,
    homeVisit: true,
    accredited: true,
    highlights: ['نتائج رقمية سريعة'],
  ),
  BookingLab(
    id: 'borg',
    name: 'معامل البرج',
    englishName: 'Al Borg',
    description: 'شبكة فروع واسعة في الشرق الأوسط',
    rating: 4.9,
    distanceKm: 2.1,
    area: 'المنصورة',
    icon: Icons.description_outlined,
    homeVisit: true,
    highlights: ['تغطية شاملة'],
  ),
  BookingLab(
    id: 'alfa',
    name: 'معامل ألفا',
    englishName: 'Alfa Lab',
    description: 'أعلى معايير الدقة والسلامة المخبرية',
    rating: 4.7,
    distanceKm: 2.8,
    area: 'المنصورة',
    icon: Icons.shield_outlined,
    highlights: ['حجز فوري', 'نتائج عبر التطبيق'],
  ),
];