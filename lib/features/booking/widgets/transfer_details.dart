import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class InstapayDetails extends StatelessWidget {
  final String link;
  final String amountText;
  final VoidCallback onCopy;
  final VoidCallback onOpen;

  const InstapayDetails({
    super.key,
    required this.link,
    required this.amountText,
    required this.onCopy,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return _DetailsBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(link,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textDark)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _MiniButton(
                  label: 'فتح الرابط',
                  icon: Icons.open_in_new,
                  filled: true,
                  onTap: onOpen,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MiniButton(
                  label: 'نسخ الرابط',
                  icon: Icons.copy,
                  onTap: onCopy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'افتح الرابط ليوجهك مباشرة إلى تطبيق إنستا باي مع تجهيز بيانات التحويل والمبلغ ($amountText) لإتمامه.',
            style: const TextStyle(
                fontSize: 11, height: 1.7, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }
}

class VodafoneDetails extends StatelessWidget {
  final String maskedNumber;
  final VoidCallback onCopy;

  const VodafoneDetails({
    super.key,
    required this.maskedNumber,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return _DetailsBox(
      child: Row(
        children: [
          const Icon(Icons.phone_android, size: 18, color: AppColors.danger),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              spacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('الرقم المباشر:',
                    style:
                        TextStyle(fontSize: 11, color: AppColors.textGrey)),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(maskedNumber,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _MiniButton(label: 'نسخ الرقم', icon: Icons.copy, onTap: onCopy),
        ],
      ),
    );
  }
}

class _DetailsBox extends StatelessWidget {
  final Widget child;
  const _DetailsBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withOpacity(.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _MiniButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  const _MiniButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = filled ? Colors.white : AppColors.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: filled ? AppColors.accent : AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border:
              Border.all(color: filled ? AppColors.accent : AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Flexible(
              child: Text(label,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: color)),
            ),
          ],
        ),
      ),
    );
  }
}