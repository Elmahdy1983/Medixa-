import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/body_zone_model.dart';

/// مجسم الجسم القابل للضغط. كل منطقة مكونة من شكل أو أكتر.
class BodyMap extends StatelessWidget {
  final List<BodyZoneModel> zones;
  final Set<String> selectedIds;
  final ValueChanged<String> onToggle;

  const BodyMap({
    super.key,
    required this.zones,
    required this.selectedIds,
    required this.onToggle,
  });

  List<Widget> _buildShapes() {
    final widgets = <Widget>[];
    for (final zone in zones) {
      final selected = selectedIds.contains(zone.id);
      for (var i = 0; i < zone.shapes.length; i++) {
        widgets.add(_ZoneShapeView(
          shape: zone.shapes[i],
          selected: selected,
          showPin: selected && i == 0,
          onTap: () => onToggle(zone.id),
        ));
      }
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: bodyMapWidth,
      height: bodyMapHeight,
      child: Stack(children: _buildShapes()),
    );
  }
}

class _ZoneShapeView extends StatelessWidget {
  final ZoneShape shape;
  final bool selected;
  final bool showPin;
  final VoidCallback onTap;

  const _ZoneShapeView({
    required this.shape,
    required this.selected,
    required this.showPin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: shape.left,
      top: shape.top,
      width: shape.width,
      height: shape.height,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.accent.withOpacity(.35)
                : const Color(0xFFDCE3F7),
            borderRadius: BorderRadius.circular(shape.radius),
            border: selected
                ? Border.all(color: AppColors.accent, width: 1.5)
                : null,
          ),
          child: showPin
              ? Center(
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}