import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// الزرار بيرسم نفسه بنفسه فوق الشاشة كلها، فالموضع بتاعه بيتحدد بالسحب
/// (مش بالـ Scaffold). ده المكان الصفر بس.
class _TopStartLocation extends FloatingActionButtonLocation {
  const _TopStartLocation();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry geometry) => Offset.zero;
}

/// زرار "التالي" للتجربة: دايرة صغيرة شفافة فيها سهم، تقدر تسحبها لأي مكان،
/// وتفضل في نفس المكان في كل الشاشات.
/// مخفي في كل الشاشات، ويظهر بس في الشاشة اللي بتنادي:
/// DevNextButton.maybe(onTap, show: true)
class DevNextButton extends StatelessWidget {
  final VoidCallback onTap;

  /// موجود للتوافق مع الكود القديم، بيظهر كـ tooltip بس
  final String label;

  const DevNextButton({super.key, required this.onTap, this.label = 'التالي'});

  static const FloatingActionButtonLocation location = _TopStartLocation();

  /// true = السهم يظهر في كل الشاشات (من غير ما تحتاج show)
  static const bool _enabled = false;

  /// استخدمه في Scaffold: floatingActionButton: DevNextButton.maybe(..., show: true)
  /// show: true = الشاشة دي بس هيظهر فيها السهم
  static Widget? maybe(VoidCallback onTap,
          {String label = 'التالي', bool show = false}) =>
      (_enabled || show) ? DevNextButton(onTap: onTap, label: label) : null;

  static const double _size = 44;
  static const double _margin = 6;

  /// المكان المحفوظ (null = لسه ما اتحركش، بيبدأ تحت على الشمال)
  static final ValueNotifier<Offset?> _position = ValueNotifier<Offset?>(null);

  Offset _clamp(Offset p, Size area) {
    final maxX = (area.width - _size - _margin).clamp(_margin, double.infinity);
    final maxY = (area.height - _size - _margin).clamp(_margin, double.infinity);
    return Offset(
      p.dx.clamp(_margin, maxX).toDouble(),
      p.dy.clamp(40.0, maxY < 40 ? 40.0 : maxY).toDouble(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final area = Size(c.maxWidth, c.maxHeight);

        return SizedBox(
          width: area.width,
          height: area.height,
          child: Stack(
            children: [
              ValueListenableBuilder<Offset?>(
                valueListenable: _position,
                builder: (context, saved, _) {
                  // الوضع الأول: تحت على الشمال فوق أزرار الشاشة
                  final start = saved ?? Offset(12, area.height - 210);
                  final p = _clamp(start, area);

                  return Positioned(
                    left: p.dx,
                    top: p.dy,
                    child: GestureDetector(
                      onTap: onTap,
                      onPanUpdate: (d) =>
                          _position.value = _clamp(p + d.delta, area),
                      child: Tooltip(
                        message: label,
                        child: Container(
                          width: _size,
                          height: _size,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(.6),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.white.withOpacity(.7), width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.18),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          // في الـ RTL السهم ده بيشاور ناحية الشمال (التالي)
                          child: const Icon(Icons.arrow_forward,
                              size: 20, color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}