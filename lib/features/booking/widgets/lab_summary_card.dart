import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/small_chip.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/booking_lab_model.dart';
import 'note_banner.dart';

class LabSummaryCard extends StatelessWidget {
  final BookingLab lab;
  final bool showFasting;
  final VoidCallback onChange;

  const LabSummaryCard({
    super.key,
    required this.lab,
    required this.showFasting,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EEFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.description_outlined,
                    size: 20, color: AppColors.accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${lab.singularName} • ${lab.area}',
                        style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    const SizedBox(height: 2),
                    const Text('مقدم الخدمة المعتمد لدى ميديكسا',
                        style: TextStyle(
                            fontSize: 13, color: AppColors.textGrey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SmallChip(text: 'تغيير', onTap: onChange),
            ],
          ),
          if (showFasting) ...[
            const SizedBox(height: 12),
            const NoteBanner(
              icon: Icons.schedule,
              text: 'يفضل الصيام 8 - 10 ساعات',
              tone: TagTone.warning,
              iconAtEnd: true,
            ),
          ],
        ],
      ),
    );
  }
}