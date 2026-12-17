import 'package:flutter/material.dart';

/// بيانات الحساب التجريبية. TODO: هتيجي من الـ API
class AccountData {
  const AccountData._();

  static const name = 'محمد المهدي';
  static const fileNumber = '#PAT-9042';
  static const city = 'المنصورة';
  static const age = '29 سنة';
  static const bloodType = 'O+';
  static const reportsCount = '4 فحوصات';
  static const planName = 'باقة ميديكسا الذكية (سنوي)';
  static const renewalDate = '24 نوفمبر 2027';
}

class ManagedPlan {
  final String id;
  final String title;
  final String description;
  final String price;
  final String unit;
  final IconData icon;
  final bool isCurrent;

  const ManagedPlan({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.unit,
    required this.icon,
    this.isCurrent = false,
  });
}

const managedPlans = [
  ManagedPlan(
    id: 'yearly',
    title: 'الباقة السنوية المميزة',
    description: 'وصول كامل للمساعد الذكي طوال العام مع توفير 45%.',
    price: '1,320',
    unit: 'ج.م/سنة',
    icon: Icons.star_rounded,
    isCurrent: true,
  ),
  ManagedPlan(
    id: 'monthly',
    title: 'الباقة الشهرية القياسية',
    description: 'التبديل إلى الباقة الشهرية المرن عند نهاية الفترة الحالية.',
    price: '200',
    unit: 'ج.م/شهر',
    icon: Icons.bolt,
  ),
];