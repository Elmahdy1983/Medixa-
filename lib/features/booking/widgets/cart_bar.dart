import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_gradients.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/gradient_button.dart';

class CartBar extends StatelessWidget {
  final int count;
  final int total;
  final VoidCallback? onViewCart;

  const CartBar({
    super.key,
    required this.count,
    required this.total,
    required this.onViewCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EEFF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.shopping_bag_outlined,
                    size: 22, color: AppColors.accent),
              ),
              PositionedDirectional(
                top: -7,
                end: -7,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColors.accent,
                  child: Text('$count',
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(Formatters.testsInCart(count),
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textGrey)),
              const SizedBox(height: 2),
              Text(Formatters.price(total),
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent)),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: 150,
            child: GradientButton(
              text: 'عرض السلة',
              icon: Icons.arrow_back,
              height: 46,
              fontSize: 16,
              colors: AppGradients.action,
              onPressed: onViewCart,
            ),
          ),
        ],
      ),
    );
  }
}