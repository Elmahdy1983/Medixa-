import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/lab_model.dart';

class LabCard extends StatelessWidget {
  final LabModel lab;
  final VoidCallback? onTap;

  const LabCard({super.key, required this.lab, this.onTap});

  /// عرض الأيقونة + المسافة، عشان صف التقييم يبدأ تحت العنوان بالظبط
  static const _metaInset = 52.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6EEFF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(lab.icon, size: 24, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(lab.name,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textDark)),
                          ),
                          const SizedBox(width: 5),
                          const Icon(Icons.verified,
                              size: 16, color: AppColors.accent),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(lab.description,
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.textGrey)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  // في الـ RTL الأيقونة دي بتنقلب وبتشاور ناحية الشمال
                  child: Icon(Icons.chevron_right,
                      size: 24, color: AppColors.textDark),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: _metaInset),
              child: _MetaRow(lab: lab),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final LabModel lab;
  const _MetaRow({required this.lab});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, size: 15, color: Colors.amber),
        const SizedBox(width: 3),
        Text('${lab.rating}',
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
        const SizedBox(width: 8),
        const Icon(Icons.location_on_outlined,
            size: 14, color: AppColors.textGrey),
        const SizedBox(width: 3),
        Flexible(
          child: Text(lab.distanceText,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFEEF1F6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(lab.tag,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5A6679))),
        ),
      ],
    );
  }
}