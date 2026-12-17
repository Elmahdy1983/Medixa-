import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/circle_icon_button.dart';

class CheckoutHeader extends StatelessWidget {
  final String title;
  const CheckoutHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(title,
              style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CircleIconButton(
              icon: Icons.arrow_back,
              onTap: () => Navigator.maybePop(context),
            ),
          ),
          const Align(
            alignment: AlignmentDirectional.centerEnd,
            child: _SecureChip(),
          ),
        ],
      ),
    );
  }
}

class _SecureChip extends StatelessWidget {
  const _SecureChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.success.withOpacity(.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.verified_user, size: 14, color: AppColors.success),
          SizedBox(width: 5),
          Text('آمن ومشفر',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF14804A))),
        ],
      ),
    );
  }
}