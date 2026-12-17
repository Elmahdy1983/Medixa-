import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/loader_glyph.dart';
import '../data/plan_model.dart';

class ActivatedPackageCard extends StatelessWidget {
  final PlanModel plan;
  const ActivatedPackageCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    final perMonth = plan.perMonthText;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EEFF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFCFE0FA)),
                ),
                child: const Center(
                  child: LoaderGlyph(size: 17, color: AppColors.accent),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(plan.packageName,
                    style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ),
              const _ActiveTag(),
            ],
          ),
          const Divider(height: 24, color: AppColors.border),
          _InfoRow(
            label: 'قيمة الاشتراك',
            value: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: plan.priceWithPeriod,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark),
                  ),
                  if (perMonth != null)
                    TextSpan(
                      text: ' ($perMonth/شهرياً)',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textGrey),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow(
            label: 'حالة التفعيل',
            value: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.check_circle, size: 15, color: AppColors.success),
                SizedBox(width: 4),
                Text('مفعل فوراً',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.success)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const _InfoRow(
            label: 'إدارة الاشتراك',
            value: Text('متاحة من الإعدادات في أي وقت',
                style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
          ),
        ],
      ),
    );
  }
}

class _ActiveTag extends StatelessWidget {
  const _ActiveTag();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.success.withOpacity(.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text('نشط الآن',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF14804A))),
          SizedBox(width: 5),
          Icon(Icons.circle, size: 6, color: AppColors.success),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final Widget value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
        const SizedBox(width: 8),
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: value,
          ),
        ),
      ],
    );
  }
}