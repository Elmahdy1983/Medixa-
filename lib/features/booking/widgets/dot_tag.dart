import 'package:flutter/material.dart';
import '../../../shared/widgets/status_tag.dart';

/// شيب بنقطة ملونة (مجاناً / جاهز للتحميل / مؤكد)
class DotTag extends StatelessWidget {
  final String text;
  final TagTone tone;

  /// أيقونة بتظهر بعد النص (على الشمال في الـ RTL)
  final IconData? trailingIcon;

  const DotTag({
    super.key,
    required this.text,
    this.tone = TagTone.success,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final color = tone.foreground;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: tone == TagTone.neutral
            ? const Color(0xFFEEF1F6)
            : tone.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(text,
              style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.bold, color: color)),
          if (trailingIcon != null) ...[
            const SizedBox(width: 6),
            Icon(trailingIcon, size: 14, color: color),
          ],
        ],
      ),
    );
  }
}