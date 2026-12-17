import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// شريط عائم فيه أيقونتين وزرار المساعد في النص
class HomeBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAssistant;

  /// true = تحاليلي على اليمين والرئيسية على الشمال (زي شاشة المتابعة)
  final bool reversed;

  const HomeBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onAssistant,
    this.reversed = false,
  });

  static const _barHeight = 64.0;
  static const _fabSize = 64.0;
  static const _fabLift = 8.0;

  @override
  Widget build(BuildContext context) {
    final home = _NavItem(
      icon: Icons.grid_view_rounded,
      selected: currentIndex == 0,
      onTap: () => onTap(0),
    );
    final tests = _NavItem(
      icon: Icons.assignment_outlined,
      selected: currentIndex == 1,
      onTap: () => onTap(1),
    );

    return SizedBox(
      height: _barHeight + _fabLift,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: _barHeight,
            margin: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F8FF),
              borderRadius: BorderRadius.circular(34),
              border: Border.all(color: const Color(0xFFE0E9FA)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(.08),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(child: reversed ? tests : home),
                const SizedBox(width: 90),
                Expanded(child: reversed ? home : tests),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: onAssistant,
              child: Container(
                width: _fabSize,
                height: _fabSize,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(.45),
                      blurRadius: 18,
                      spreadRadius: 1,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(Icons.smart_toy_outlined,
                    size: 30, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,
              size: 26,
              color: selected ? AppColors.accent : const Color(0xFF8E9BB5)),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: selected ? AppColors.accent : Colors.transparent,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}