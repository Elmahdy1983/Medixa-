import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/validators.dart';
import 'custom_text_field.dart';

class PhoneField extends StatelessWidget {
  final TextEditingController controller;
  const PhoneField({super.key, required this.controller});

  static const _maxLength = 11;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: 'رقم الهاتف',
      hint: '01XX XXX XXXX',
      controller: controller,
      keyboardType: TextInputType.phone,
      textAlign: TextAlign.right,
      textDirection: TextDirection.ltr,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(_maxLength),
      ],
      validator: Validators.phone,
      suffix: const _CountryBox(),
    );
  }
}

/// مربع كود الدولة (علم مصر + كود الدولة) على شمال الحقل
class _CountryBox extends StatelessWidget {
  const _CountryBox();

  // التصميم بيعرض "+2" (مقصوص)، وده الكود الصحيح لمصر
  static const _code = '+20';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFE6EEFF),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.primary, width: 1.3),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              _EgyptFlag(),
              SizedBox(width: 5),
              Text(_code,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
            ],
          ),
        ),
      ),
    );
  }
}

class _EgyptFlag extends StatelessWidget {
  const _EgyptFlag();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SizedBox(
        width: 26,
        height: 18,
        child: Column(
          children: [
            Expanded(child: Container(color: const Color(0xFFCE1126))),
            Expanded(child: Container(color: Colors.white)),
            Expanded(child: Container(color: Colors.black)),
          ],
        ),
      ),
    );
  }
}