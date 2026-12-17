import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/status_tag.dart';

class SpecialtyCard extends StatelessWidget {
  final String name;
  final String englishName;
  final String reason;
  final VoidCallback onShare;

  const SpecialtyCard({
    super.key,
    required this.name,
    required this.englishName,
    required this.reason,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent, width: 1.8),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(.14),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              color: const Color(0xFFE6EFFF),
              child: Row(
                children: [
                  const Icon(Icons.circle, size: 7, color: AppColors.accent),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text('الترشيح الأساسي الأنسب لحالتك',
                        style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary)),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('الأولوية 1',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.menu_book_outlined,
                            size: 24, color: Colors.white),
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
                                Text(name,
                                    style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textDark)),
                                const StatusTag(
                                    text: 'الخيار الأول',
                                    tone: TagTone.success),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Directionality(
                              textDirection: TextDirection.ltr,
                              child: Text(englishName,
                                  style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textGrey)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F6FB),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(reason,
                        style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.8,
                            color: Color(0xFF4A5670))),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: onShare,
                    child: Container(
                      width: double.infinity,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6EFFF),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFBCD2F7)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text('مشاركة تقرير PDF مع الطبيب',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accent)),
                          SizedBox(width: 6),
                          Icon(Icons.ios_share,
                              size: 16, color: AppColors.accent),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}