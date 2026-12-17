import 'package:flutter/material.dart';

/// زرار بتدرج أزرق → بنفسجي (زي زرار الاشتراك في التصميم)
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;
  final double fontSize;

  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.height = 56,
    this.fontSize = 16, required List<Color> colors,
  });

  static const _start = Color(0xFF0A7FD6);
  static const _end = Color(0xFF3D3FD8);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(32);

    return Opacity(
      opacity: onPressed == null ? .5 : 1,
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [_start, _end],
          ),
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: _end.withOpacity(.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: SizedBox(
            width: double.infinity,
            height: height,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(text,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: fontSize,
                        fontWeight: FontWeight.bold)),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(icon, size: 20, color: Colors.white),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}