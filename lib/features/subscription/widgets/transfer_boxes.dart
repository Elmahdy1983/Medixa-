import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// تفاصيل إنستا باي: الرابط + نسخ + فتح في صف واحد، وتحتهم الوصف
class InstapayBox extends StatelessWidget {
  final String link;
  final String amountText;
  final VoidCallback onCopy;
  final VoidCallback onOpen;

  const InstapayBox({
    super.key,
    required this.link,
    required this.amountText,
    required this.onCopy,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return _BoxShell(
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
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(link,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textDark)),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              _MiniButton(
                  label: 'نسخ الرابط', icon: Icons.copy, onTap: onCopy),
              const SizedBox(width: 6),
              _MiniButton(
                label: 'فتح الرابط',
                icon: Icons.open_in_new,
                filled: true,
                onTap: onOpen,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'فتح الرابط يوجهك مباشرة إلى تطبيق إنستا باي مع تجهيز بيانات التحويل والمبلغ ($amountText) تلقائياً.',
            style: const TextStyle(
                fontSize: 12, height: 1.7, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }
}

/// تفاصيل فودافون كاش: الرقم المخفي + زرار النسخ
class VodafoneBox extends StatelessWidget {
  final String maskedNumber;
  final VoidCallback onCopy;

  const VodafoneBox({
    super.key,
    required this.maskedNumber,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return _BoxShell(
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
                        TextStyle(fontSize: 13, color: AppColors.textGrey)),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(maskedNumber,
                      style: const TextStyle(
                          fontSize: 15,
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

class _BoxShell extends StatelessWidget {
  final Widget child;
  const _BoxShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F6FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDCE6F7)),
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
    final color = filled ? Colors.white : AppColors.textDark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: filled ? AppColors.accent : AppColors.white,
          borderRadius: BorderRadius.circular(9),
          border:
              Border.all(color: filled ? AppColors.accent : AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
            Text(label,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color)),
          ],
        ),
      ),
    );
  }
}