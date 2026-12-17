import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';

class AccountMenuCard extends StatelessWidget {
  final VoidCallback onArchive;
  final VoidCallback onPrivacy;
  final VoidCallback onEmergency;

  const AccountMenuCard({
    super.key,
    required this.onArchive,
    required this.onPrivacy,
    required this.onEmergency,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _MenuRow(
            icon: Icons.description_outlined,
            color: AppColors.accent,
            title: 'أرشيف النتائج والتقارير',
            subtitle: 'عرض وتحميل ملفات PDF السابقة',
            onTap: onArchive,
          ),
          const Divider(height: 1, color: AppColors.border),
          _MenuRow(
            icon: Icons.shield_outlined,
            color: AppColors.success,
            title: 'الخصوصية وحماية البيانات',
            subtitle: 'مشفرة بالكامل بمعيار AES-256',
            trailingTag: const StatusTag(text: 'آمن', tone: TagTone.success),
            onTap: onPrivacy,
          ),
          const Divider(height: 1, color: AppColors.border),
          _MenuRow(
            icon: Icons.favorite_border,
            color: AppColors.danger,
            title: 'تنبيه طبي وطوارئ',
            titleTag: const StatusTag(text: '123', tone: TagTone.danger),
            subtitle: 'إرشاد أولي وليس تشخيصاً • الإسعاف: 123',
            onTap: onEmergency,
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final Widget? titleTag;
  final Widget? trailingTag;
  final VoidCallback onTap;

  const _MenuRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.titleTag,
    this.trailingTag,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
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
                      Text(title,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      if (titleTag != null) titleTag!,
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12.5, color: AppColors.textGrey)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (trailingTag != null)
              trailingTag!
            else
              // في الـ RTL الأيقونة دي بتنقلب وبتشاور ناحية الشمال
              const Icon(Icons.chevron_right,
                  size: 22, color: AppColors.textGrey),
          ],
        ),
      ),
    );
  }
}