import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/icon_title_row.dart';
import '../../booking/data/payment_options.dart';

class PaymentMethodCard extends StatelessWidget {
  final VoidCallback onChange;
  const PaymentMethodCard({super.key, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          const IconTitleRow(
            icon: Icons.credit_card_outlined,
            title: 'وسيلة الدفع والفواتير',
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5FC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFDCE6F7)),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE60000),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('VF',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: Colors.white)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('فودافون كاش / المحفظة المربوطة',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      const SizedBox(height: 3),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          Formatters.maskPhone(PaymentAccounts.vodafoneNumber),
                          style: const TextStyle(
                              fontSize: 12.5, color: AppColors.textGrey),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onChange,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6EFFF),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFBCD2F7)),
                    ),
                    child: const Text('تغيير',
                        style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}