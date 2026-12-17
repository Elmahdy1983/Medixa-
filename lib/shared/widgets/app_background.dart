import 'package:flutter/material.dart';

/// الخلفية المتدرجة الفاتحة المشتركة بين الشاشات
class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE8F0FF), Color(0xFFF8FAFF)],
        ),
      ),
      child: child,
    );
  }
}