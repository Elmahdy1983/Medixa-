import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/plan_model.dart';

class PlanCard extends StatelessWidget {
  final PlanModel plan;
  final bool selected;
  final VoidCallback onTap;

  const PlanCard({
    super.key,
    required this.plan,
    required this.selected,
    required this.onTap,
  });

  bool get _hasTopBadge => plan.recommended && plan.badge != null;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.only(top: _hasTopBadge ? 12 : 0),
          child: GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                  16, _hasTopBadge ? 22 : 16, 16, 16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: selected ? AppColors.accent : AppColors.border,
                  width: selected ? 2 : 1,
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: AppColors.accent.withOpacity(.18),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  _Radio(selected: selected),
                  const SizedBox(width: 12),
                  Expanded(child: _Info(plan: plan)),
                  const SizedBox(width: 8),
                  _Price(plan: plan),
                ],
              ),
            ),
          ),
        ),
        if (_hasTopBadge)
          PositionedDirectional(
            top: 0,
            start: 22,
            child: _TopBadge(text: 'الأكثر توفيراً • ${plan.badge}'),
          ),
      ],
    );
  }
}

class _TopBadge extends StatelessWidget {
  final String text;
  const _TopBadge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(width: 4),
          const Icon(Icons.bolt, size: 14, color: Colors.white),
        ],
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  final bool selected;
  const _Radio({required this.selected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.accent : AppColors.white,
        border: Border.all(
          color: selected ? AppColors.accent : const Color(0xFFCBD5E6),
          width: 1.5,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}

class _Info extends StatelessWidget {
  final PlanModel plan;
  const _Info({required this.plan});

  static const _sub = TextStyle(fontSize: 13, color: AppColors.textGrey);

  @override
  Widget build(BuildContext context) {
    final original = plan.originalMonthlyText;
    final perMonth = plan.perMonthText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(plan.title,
                style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
            if (plan.recommended)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFD4E4FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('موصى به',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary)),
              ),
          ],
        ),
        const SizedBox(height: 4),
        if (perMonth != null && original != null)
          Text.rich(
            TextSpan(
              style: _sub,
              children: [
                TextSpan(text: '$perMonth بدلاً من '),
                TextSpan(
                  text: original,
                  style: const TextStyle(
                      decoration: TextDecoration.lineThrough),
                ),
                const TextSpan(text: ' / شهرياً'),
              ],
            ),
          )
        else
          Text(plan.renewalNote ?? '', style: _sub),
      ],
    );
  }
}

class _Price extends StatelessWidget {
  final PlanModel plan;
  const _Price({required this.plan});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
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
                    color: AppColors.textDark),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Text(plan.period,
            style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
      ],
    );
  }
}