import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

enum ReadingStatus { normal, review }

class ReportReading {
  final String name;
  final String reference;
  final String value;
  final String unit;
  final ReadingStatus status;

  const ReportReading({
    required this.name,
    required this.reference,
    required this.value,
    this.unit = '',
    required this.status,
  });
}

class ReportModel {
  final String id;
  final String listTitle;
  final String detailsTitle;
  final String screenTitle;
  final String badge;
  final IconData listIcon;
  final IconData detailsIcon;
  final Color color;
  final String note;
  final String readingsTitle;
  final String readingsCount;
  final List<ReportReading> readings;

  const ReportModel({
    required this.id,
    required this.listTitle,
    required this.detailsTitle,
    required this.screenTitle,
    required this.badge,
    required this.listIcon,
    required this.detailsIcon,
    required this.color,
    required this.note,
    required this.readingsTitle,
    required this.readingsCount,
    required this.readings,
  });
}

// TODO: استبدليها ببيانات الـ API
const reportCbc = ReportModel(
  id: 'cbc',
  listTitle: 'صورة دم كاملة (CBC)',
  detailsTitle: 'صورة دم كاملة ( CBC )',
  screenTitle: 'تفاصيل نتيجة CBC',
  badge: 'CBC',
  listIcon: Icons.science_outlined,
  detailsIcon: Icons.description_outlined,
  color: AppColors.accent,
  note:
      'معظم المؤشرات ضمن النطاق المرجعي الطبيعي، ويُفضَّل عرض التقرير على طبيبك المختص للتقييم السريري الكامل.',
  readingsTitle: 'المؤشرات والقيم المرجعية',
  readingsCount: '4 تحاليل فرعية',
  readings: [
    ReportReading(
      name: 'الهيموغلوبين (Hemoglobin)',
      reference: '13.5 - 17.5 g/dL',
      value: '14.8',
      unit: 'g/dL',
      status: ReadingStatus.normal,
    ),
    ReportReading(
      name: 'كريات الدم البيضاء (WBC)',
      reference: '4.5 - 11.0 ×10³/µL',
      value: '6.9',
      unit: '×10³/µL',
      status: ReadingStatus.normal,
    ),
    ReportReading(
      name: 'الصفائح الدموية (Platelets)',
      reference: '150 - 450 ×10³/µL',
      value: '265',
      unit: '×10³/µL',
      status: ReadingStatus.normal,
    ),
    ReportReading(
      name: 'الهيماتوكريت (Hematocrit)',
      reference: '41 - 50%',
      value: '40.2%',
      status: ReadingStatus.review,
    ),
  ],
);

const reportFbs = ReportModel(
  id: 'fbs',
  listTitle: 'سكر الدم',
  detailsTitle: 'تحليل سكر الدم (Blood Sugar)',
  screenTitle: 'تفاصيل نتيجة سكر الدم',
  badge: 'FBS',
  listIcon: Icons.water_drop_outlined,
  detailsIcon: Icons.water_drop_outlined,
  color: AppColors.success,
  note:
      'توضح القراءات التالية مستوى الجلوكوز في الدم، ويُفضَّل عرض التقرير على طبيبك المختص لتقييمه بدقة.',
  readingsTitle: 'قراءات سكر الدم والنطاقات المرجعية',
  readingsCount: '3 قراءات',
  readings: [
    ReportReading(
      name: 'سكر الدم الصائم (Fasting Glucose)',
      reference: '70 - 99 mg/dL',
      value: '92',
      unit: 'mg/dL',
      status: ReadingStatus.normal,
    ),
    ReportReading(
      name: 'متوسط الجلوكوز التقديري (eAG)',
      reference: '< 117 mg/dL',
      value: '104',
      unit: 'mg/dL',
      status: ReadingStatus.normal,
    ),
    ReportReading(
      name: 'سكر بعد الأكل بساعتين (2h Postprandial)',
      reference: '< 140 mg/dL',
      value: '148',
      unit: 'mg/dL',
      status: ReadingStatus.review,
    ),
  ],
);

const allReports = [reportCbc, reportFbs];