import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/accent_top_card.dart';
import '../../../shared/widgets/icon_title_row.dart';
import '../../../shared/widgets/status_tag.dart';
import '../../booking/widgets/dot_tag.dart';
import '../data/account_data.dart';

class CurrentPlanCard extends StatelessWidget {
  final VoidCallback onManageRenewal;
  final VoidCallback onStopRenewal;

  const CurrentPlanCard({
    super.key,
    required this.onManageRenewal,
    required this.onStopRenewal,
  });

  @override
  Widget build(BuildContext context) {
    return AccentTopCard(
      colors: const [Color(0xFF2563EB), Color(0xFF3D3FD8)],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconTitleRow(
            icon: Icons.star_rounded,
            title: 'باقتك الحالية',
            trailing: DotTag(text: 'مفعلة • سنوي'),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Text('الباقة السنوية المميزة',
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark)),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '1,320',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: AppColors.accent),
                        ),
                        TextSpan(
                          text: ' ج.م / سنوياً',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textGrey),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 4),
                  StatusTag(text: 'توفير 45%', tone: TagTone.success),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'تشمل تحليلات غير محدودة للمساعد الذكي، توجيه الفحوصات، وأولوية المتابعة.',
            style: TextStyle(
                fontSize: 13, height: 1.7, color: AppColors.textGrey),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5FC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFDCE6F7)),
            ),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFBCD2F7)),
                  ),
                  child: const Icon(Icons.sync,
                      size: 16, color: AppColors.accent),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'التجديد التلقائي مفعل • موعد التجديد القادم: ${AccountData.renewalDate}',
                    style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: AppColors.textDark),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Button(
                  label: 'إدارة التجديد',
                  background: const Color(0xFFE6EFFF),
                  border: const Color(0xFFBCD2F7),
                  color: AppColors.accent,
                  onTap: onManageRenewal,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Button(
                  label: 'إيقاف التجديد التلقائي',
                  background: const Color(0xFFEEF1F6),
                  border: AppColors.border,
                  color: const Color(0xFF55627C),
                  onTap: onStopRenewal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Button extends StatelessWidget {
  final String label;
  final Color background;
  final Color border;
  final Color color;
  final VoidCallback onTap;

  const _Button({
    required this.label,
    required this.background,
    required this.border,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Text(label,
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: color)),
      ),
    );
  }
}