import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// كارت من كروت إخلاء المسؤولية: أيقونة + عنوان + نص مضبوط
class DisclaimerCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String body;
  final Color background;
  final Color borderColor;
  final Color titleColor;
  final Color bodyColor;
  final Widget? trailing;
  final bool elevated;

  const DisclaimerCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.body,
    this.background = AppColors.white,
    this.borderColor = AppColors.border,
    this.titleColor = AppColors.textDark,
    this.bodyColor = const Color(0xFF4A5670),
    this.trailing,
    this.elevated = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: AppColors.accent.withOpacity(.12),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 17, color: iconColor),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title,
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: titleColor)),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 10),
          // start بدل justify: الكلمات بمسافات عادية من غير فراغات كبيرة
          Text(body,
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 13.5, height: 1.8, color: bodyColor)),
        ],
      ),
    );
  }
}