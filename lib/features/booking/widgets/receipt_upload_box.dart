import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/dashed_border.dart';

class ReceiptUploadBox extends StatelessWidget {
  final XFile? file;
  final VoidCallback onPick;

  const ReceiptUploadBox({super.key, required this.file, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.upload_outlined, size: 18, color: AppColors.primary),
              SizedBox(width: 8),
              Expanded(
                child: Text('إرفاق صورة التحويل',
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ),
              SizedBox(width: 8),
              // في أقصى الشمال
              _MethodsChip(),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onPick,
            child: DashedBorder(
              color: AppColors.accent.withOpacity(.5),
              child: SizedBox(
                width: double.infinity,
                height: 180,
                child: file == null
                    ? const _EmptyState()
                    : Padding(
                        padding: const EdgeInsets.all(6),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(file!.path),
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          if (file != null) ...[
            const SizedBox(height: 8),
            const Center(
              child: Text('تم إرفاق الصورة • اضغط لتغييرها',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success)),
            ),
          ],
        ],
      ),
    );
  }
}

/// شيب "إنستا باي أو فودافون كاش" (خط عريض ولون أزرق غامق على خلفية زرقا فاتحة)
class _MethodsChip extends StatelessWidget {
  const _MethodsChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF9DB8EE)),
      ),
      child: const Text('إنستا باي أو فودافون كاش',
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primary)),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.image_outlined, size: 30, color: AppColors.primary),
        const SizedBox(height: 8),
        const Text('ارفع سكرين شوت التحويل',
            style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
        const SizedBox(height: 4),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'صورة واضحة لإيصال التحويل من إنستا باي أو فودافون كاش (PNG, JPG)',
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: 12, height: 1.6, color: AppColors.textGrey),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text('اختيار صورة +',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary)),
        ),
      ],
    );
  }
}