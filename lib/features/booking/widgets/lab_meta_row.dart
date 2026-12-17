import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/booking_lab_model.dart';

/// سطر التقييم + المسافة + حالة الفتح
class LabMetaRow extends StatelessWidget {
  final BookingLab lab;
  final String distanceText;

  /// النص لما المعمل يكون مفتوح (متاح اليوم / مفتوح اليوم)
  final String openText;

  const LabMetaRow({
    super.key,
    required this.lab,
    required this.distanceText,
    this.openText = 'متاح اليوم',
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _Meta(
          icon: Icons.star,
          iconColor: Colors.amber,
          text: '${lab.rating}',
          bold: true,
        ),
        const _Dot(),
        _Meta(icon: Icons.location_on_outlined, text: distanceText),
        const _Dot(),
        _OpenState(open: lab.openToday, openText: openText),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3,
      height: 3,
      decoration: const BoxDecoration(
        color: Color(0xFFB8C2D6),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String text;
  final bool bold;

  const _Meta({
    required this.icon,
    required this.text,
    this.iconColor = AppColors.textGrey,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 3),
        Text(text,
            style: TextStyle(
                fontSize: 12.5,
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                color: bold ? AppColors.textDark : AppColors.textGrey)),
      ],
    );
  }
}

class _OpenState extends StatelessWidget {
  final bool open;
  final String openText;
  const _OpenState({required this.open, required this.openText});

  @override
  Widget build(BuildContext context) {
    final color = open ? AppColors.success : AppColors.textGrey;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(open ? openText : 'مغلق اليوم',
            style: TextStyle(
                fontSize: 12.5, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}