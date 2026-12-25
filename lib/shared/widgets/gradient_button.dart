import 'package:flutter/material.dart';

/// زرار بتدرج لوني (الافتراضي أزرق → بنفسجي زي زرار الاشتراك)
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// true = الأيقونة قبل النص (على اليمين في الـ RTL)
  final bool iconFirst;
  final List<Color> colors;
  final double height;
  final double fontSize;

  static const defaultColors = [Color(0xFF0A7FD6), Color(0xFF3D3FD8)];

  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.iconFirst = false,
    this.colors = defaultColors,
    this.height = 56,
    this.fontSize = 18,
  });

  /// في الـ RTL أيقونة arrow_back بتتعكس وبتبقى →، والتصميم عايز ←
  IconData? get _icon => icon == Icons.arrow_back ? Icons.arrow_forward : icon;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(32);
    final shown = _icon;
    final iconWidget =
        shown == null ? null : Icon(shown, size: 20, color: Colors.white);

    return Opacity(
      opacity: onPressed == null ? .5 : 1,
      child: Container(
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: colors,
          ),
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: colors.last.withOpacity(.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onPressed,
            borderRadius: radius,
            child: Padding(
              // حشو جانبي: النص ما يلمسش حواف الزرار
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (iconWidget != null && iconFirst) ...[
                    iconWidget,
                    const SizedBox(width: 8),
                  ],
                  // Flexible + FittedBox: لو النص أطول من الزرار يصغر لوحده
                  // وإلا يفضل بحجمه العادي بالظبط
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(text,
                          maxLines: 1,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: fontSize,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                  if (iconWidget != null && !iconFirst) ...[
                    const SizedBox(width: 8),
                    iconWidget,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}