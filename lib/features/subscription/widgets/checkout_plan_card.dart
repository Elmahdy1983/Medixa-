import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/plan_model.dart';

class CheckoutPlanCard extends StatelessWidget {
  final PlanModel plan;
  const CheckoutPlanCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    final original = plan.originalTotalText;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PlanIcon(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(plan.packageName,
                            style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                        if (plan.badge != null)
                          StatusTag(text: plan.badge!, tone: TagTone.success),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(plan.renewalSummary,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textGrey)),
                  ],
                ),
              ),
              if (original != null) ...[
                const SizedBox(width: 8),
                Text(original,
                    style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textGrey,
                        decoration: TextDecoration.lineThrough)),
              ],
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Text('الإجمالي المستحق اليوم',
                  style: TextStyle(fontSize: 14, color: AppColors.textDark)),
              const Spacer(),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: plan.priceNumber,
                      style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.accent),
                    ),
                    const TextSpan(
                      text: ' ${PlanModel.currency}',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlanIcon extends StatelessWidget {
  const _PlanIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A9BFF), Color(0xFF2F5BFF)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.auto_awesome, size: 20, color: Colors.white),
    );
  }
}