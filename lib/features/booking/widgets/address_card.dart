import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import 'note_banner.dart';

class AddressCard extends StatelessWidget {
  final String address;
  final String note;
  final VoidCallback onChange;

  const AddressCard({
    super.key,
    required this.address,
    required this.note,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 19, color: AppColors.accent),
              const SizedBox(width: 8),
              const Expanded(
                child: Text('عنوان السحب المنزلي',
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ),
              GestureDetector(
                onTap: onChange,
                behavior: HitTestBehavior.opaque,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Text('تغيير',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accent)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(address,
              style: const TextStyle(
                  fontSize: 14.5, height: 1.7, color: AppColors.textDark)),
          const SizedBox(height: 10),
          NoteBanner(
            icon: Icons.schedule,
            text: note,
            tone: TagTone.warning,
            iconAtEnd: true,
          ),
        ],
      ),
    );
  }
}