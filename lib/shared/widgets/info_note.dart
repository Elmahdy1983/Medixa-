import 'package:flutter/material.dart';
import 'status_tag.dart';

/// شريط ملاحظة بأيقونة ونص فيه أجزاء ملونة (زي رقم الطوارئ)
class InfoNote extends StatelessWidget {
  final IconData icon;
  final List<InlineSpan> spans;
  final TagTone tone;
  final Color? textColor;
  final bool boxedIcon;

  const InfoNote({
    super.key,
    required this.icon,
    required this.spans,
    this.tone = TagTone.info,
    this.textColor,
    this.boxedIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = tone.foreground;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Row(
        children: [
          if (boxedIcon)
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: color.withOpacity(.25)),
              ),
              child: Icon(icon, size: 18, color: color),
            )
          else
            Icon(icon, size: 19, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: TextStyle(
                    fontSize: 13, height: 1.7, color: textColor ?? color),
                children: spans,
              ),
            ),
          ),
        ],
      ),
    );
  }
}