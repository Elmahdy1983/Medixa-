import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/accent_top_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/account_data.dart';

class AccountSubscriptionCard extends StatelessWidget {
  final VoidCallback onManage;
  final VoidCallback onStopRenewal;

  const AccountSubscriptionCard({
    super.key,
    required this.onManage,
    required this.onStopRenewal,
  });

  @override
  Widget build(BuildContext context) {
    return AccentTopCard(
      colors: const [Color(0xFF2563EB), Color(0xFF3D3FD8)],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.star_rounded,
                    size: 22, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('اشتراك المساعد الذكي',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    SizedBox(height: 2),
                    Text('مدعوم بنموذج ميديكسا الطبي الفوري',
                        style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accent)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const StatusTag(text: 'مفعل', tone: TagTone.success, pill: true),
            ],
          ),
          const Divider(height: 24, color: AppColors.border),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(AccountData.planName,
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                        StatusTag(text: 'بريميوم', tone: TagTone.info),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text('التجديد القادم: ${AccountData.renewalDate}',
                        style: TextStyle(
                            fontSize: 13, color: AppColors.textGrey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const _CycleBox(),
            ],
          ),
          const SizedBox(height: 8),
          const Text('يشمل تحليل الأعراض الذكي وتوجيه الفحوصات المعملية بدقة.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textGrey)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  label: 'إدارة أو تغيير الباقة',
                  icon: Icons.settings_outlined,
                  solid: true,
                  onTap: onManage,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ActionButton(
                  label: 'إيقاف التجديد التلقائي',
                  solid: false,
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

class _CycleBox extends StatelessWidget {
  const _CycleBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFBCD2F7)),
      ),
      child: Column(
        children: const [
          Text('الدورة',
              style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
          SizedBox(height: 2),
          Text('سنوي',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary)),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool solid;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    this.icon,
    required this.solid,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = solid ? Colors.white : AppColors.textDark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: solid ? AppColors.accent : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: solid ? AppColors.accent : AppColors.border, width: 1.2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: color)),
            ),
            if (icon != null) ...[
              const SizedBox(width: 6),
              Icon(icon, size: 16, color: color),
            ],
          ],
        ),
      ),
    );
  }
}