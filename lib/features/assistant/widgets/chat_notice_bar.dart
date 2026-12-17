import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ChatNoticeBar extends StatelessWidget {
  final VoidCallback onEmergency;
  const ChatNoticeBar({super.key, required this.onEmergency});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 14, color: AppColors.textGrey),
          const SizedBox(width: 6),
          const Expanded(
            child: Text('تنبيه: للإرشاد فقط ولا يغني عن الطبيب.',
                style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
          ),
          GestureDetector(
            onTap: onEmergency,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.dangerLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.danger.withOpacity(.4)),
              ),
              child: const Text('طوارئ 123',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.danger)),
            ),
          ),
        ],
      ),
    );
  }
}