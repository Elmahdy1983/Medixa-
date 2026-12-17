import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/status_tag.dart';

enum NoteIconStyle { plain, boxed, filled }

/// شريط ملاحظة ملون (تحذير / ضمان / معلومة)
class NoteBanner extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? title;
  final TagTone tone;

  /// true = الأيقونة على الشمال (آخر الصف في الـ RTL)
  final bool iconAtEnd;
  final NoteIconStyle iconStyle;

  const NoteBanner({
    super.key,
    required this.icon,
    required this.text,
    this.title,
    this.tone = TagTone.neutral,
    this.iconAtEnd = false,
    this.iconStyle = NoteIconStyle.plain,
  });

  Widget _buildIcon(Color color) {
    switch (iconStyle) {
      case NoteIconStyle.plain:
        return Icon(icon, size: 19, color: color);
      case NoteIconStyle.boxed:
        return Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 18, color: color),
        );
      case NoteIconStyle.filled:
        return Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(icon, size: 16, color: Colors.white),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = tone.foreground;
    final iconWidget = _buildIcon(color);

    final textWidget = Expanded(
      child: Text.rich(
        TextSpan(
          style: TextStyle(fontSize: 13, height: 1.7, color: color),
          children: [
            if (title != null)
              TextSpan(
                text: '$title ',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            TextSpan(text: text),
          ],
        ),
      ),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Row(
        children: iconAtEnd
            ? [textWidget, const SizedBox(width: 10), iconWidget]
            : [iconWidget, const SizedBox(width: 10), textWidget],
      ),
    );
  }
}