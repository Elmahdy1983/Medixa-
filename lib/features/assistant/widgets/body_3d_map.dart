import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// جزء بيضاوي (إحداثيات المجسم: y من 0 للقدم لـ 1 لقمة الرأس، z+ للأمام)
class _Ell {
  final double x, y, z, rx, ry, rz;
  const _Ell(this.x, this.y, this.z, this.rx, this.ry, this.rz);
}

/// منطقة قابلة للضغط (id نفس id مناطق الأعراض)
class _Zone {
  final String id;

  /// 1 = بتظهر من الأمام بس، -1 = من الخلف بس، 0 = من الاتجاهين
  final int side;
  final List<_Ell> parts;

  /// أي أجزاء بيتحط عليها النقطة الإرشادية
  final List<int> dots;

  const _Zone(this.id, this.side, this.parts, this.dots);

  bool visible(double cosA) =>
      side == 0 || (side > 0 ? cosA > -0.3 : cosA < 0.3);
}

/// مجسم الجسم الحقيقي: 48 صورة مرسومة من نفس المجسم ثلاثي الأبعاد.
/// بيلف بالسحب 360 درجة، والمناطق بتتضغط وتتحدد.
class Body3DMap extends StatefulWidget {
  final Set<String> selectedIds;
  final ValueChanged<String> onToggle;

  /// true = المجسم مواجه الخلف
  final bool facingBack;

  /// بيتنادى لما المستخدم يلف المجسم ويعدي من الأمام للخلف أو العكس
  final ValueChanged<bool> onFacingChanged;

  const Body3DMap({
    super.key,
    required this.selectedIds,
    required this.onToggle,
    required this.facingBack,
    required this.onFacingChanged,
  });

  @override
  State<Body3DMap> createState() => _Body3DMapState();
}

class _Body3DMapState extends State<Body3DMap>
    with SingleTickerProviderStateMixin {
  static const _frames = 48;
  static const _height = 400.0;

  // مقاس الصورة الأصلي 440 × 720 (الجسم 640 وحدة = ارتفاع 1.0)
  static const _imgW = 440.0;
  static const _imgH = 720.0;
  static const _width = _height * _imgW / _imgH;
  static const _dragSpeed = .013;

  static const _zones = <_Zone>[
    _Zone(
      'head',
      0,
      [
        _Ell(0.002, 0.93, -0.005, .062, .07, .06),
        _Ell(0.002, 0.975, 0.02, .03, .03, .03),
      ],
      [1],
    ),
    _Zone('nose', 1, [_Ell(0.002, 0.915, 0.055, .02, .022, .03)], [0]),
    _Zone('neck', 0, [_Ell(0.0, 0.85, -0.01, .035, .03, .04)], [0]),
    _Zone(
      'chest',
      1,
      [
        _Ell(0.0, 0.74, 0.03, .125, .065, .06),
        _Ell(-0.06, 0.775, 0.03, .03, .03, .03),
      ],
      [1],
    ),
    _Zone('heart', 1, [_Ell(0.055, 0.715, 0.035, .04, .04, .035)], [0]),
    _Zone('abdomen', 1, [_Ell(0.0, 0.62, 0.03, .11, .065, .06)], [0]),
    _Zone('back', -1, [_Ell(0.0, 0.70, -0.05, .14, .13, .05)], [0]),
    _Zone(
      'kidney',
      -1,
      [
        _Ell(0.06, 0.62, -0.05, .04, .05, .04),
        _Ell(-0.06, 0.62, -0.05, .04, .05, .04),
      ],
      [0, 1],
    ),
    _Zone(
      'arms',
      0,
      [
        _Ell(0.13, 0.74, -0.02, .055, .055, .055),
        _Ell(0.175, 0.655, -0.02, .045, .045, .045),
        _Ell(0.21, 0.60, -0.01, .042, .042, .042),
        _Ell(0.26, 0.51, 0.02, .04, .045, .04),
        _Ell(-0.13, 0.74, -0.02, .055, .055, .055),
        _Ell(-0.175, 0.655, -0.02, .045, .045, .045),
        _Ell(-0.21, 0.60, -0.01, .042, .042, .042),
        _Ell(-0.26, 0.51, 0.02, .04, .045, .04),
      ],
      [1, 5],
    ),
    _Zone(
      'legs',
      0,
      [
        _Ell(0.085, 0.43, -0.005, .075, .11, .075),
        _Ell(0.095, 0.16, -0.015, .055, .11, .055),
        _Ell(0.105, 0.03, 0.02, .05, .03, .08),
        _Ell(-0.085, 0.43, -0.005, .075, .11, .075),
        _Ell(-0.095, 0.16, -0.015, .055, .11, .055),
        _Ell(-0.105, 0.03, 0.02, .05, .03, .08),
      ],
      [0, 3],
    ),
    _Zone(
      'knees',
      0,
      [
        _Ell(0.085, 0.30, 0.0, .06, .045, .06),
        _Ell(-0.085, 0.30, 0.0, .06, .045, .06),
      ],
      [0, 1],
    ),
  ];

  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );

  late double _angle = widget.facingBack ? math.pi : 0;
  double _from = 0;
  double _to = 0;
  bool _precached = false;

  bool get _isBack => math.cos(_angle) < 0;

  int get _frame =>
      ((_angle / (2 * math.pi)) * _frames).round() % _frames;

  /// الزاوية الفعلية للصورة المعروضة (عشان النقط تطابق الصورة)
  double get _frameAngle => _frame * 2 * math.pi / _frames;

  static String _path(int i) =>
      'assets/body/body_${i.toString().padLeft(2, '0')}.webp';

  @override
  void initState() {
    super.initState();
    _anim.addListener(() {
      setState(() {
        _angle =
            _from + (_to - _from) * Curves.easeInOut.transform(_anim.value);
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    // تحميل كل الصور مقدماً عشان اللف يبقى ناعم
    for (var i = 0; i < _frames; i++) {
      precacheImage(AssetImage(_path(i)), context);
    }
  }

  @override
  void didUpdateWidget(covariant Body3DMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.facingBack != widget.facingBack &&
        widget.facingBack != _isBack) {
      _snapTo(widget.facingBack ? math.pi : 0);
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  /// بيلف المجسم لأقرب زاوية مكافئة للهدف (أمام = 0، خلف = π)
  void _snapTo(double target) {
    const full = 2 * math.pi;
    _from = _angle;
    _to = target + full * ((_angle - target) / full).round();
    _anim.forward(from: 0);
  }

  void _onDrag(DragUpdateDetails details) {
    _anim.stop();
    setState(() => _angle += details.delta.dx * _dragSpeed);
    if (_isBack != widget.facingBack) widget.onFacingChanged(_isBack);
  }

  /// بيحدد المنطقة اللي اتضغط عليها (الأقرب لمركزها)
  void _onTap(Offset p) {
    final a = _frameAngle;
    final cosA = math.cos(a);
    final sinA = math.sin(a);
    const k = _height / _imgH;
    const u = 640 * k;

    String? best;
    var bestScore = double.infinity;

    for (final zone in _zones) {
      if (!zone.visible(cosA)) continue;
      for (final e in zone.parts) {
        final cx = _width / 2 + (e.x * cosA + e.z * sinA) * u;
        final cy = (680 - e.y * 640) * k;
        final rxs = math.sqrt(
                math.pow(e.rx * cosA, 2) + math.pow(e.rz * sinA, 2)) *
            u;
        final rys = e.ry * u;
        final dx = (p.dx - cx) / math.max(rxs, 6.0);
        final dy = (p.dy - cy) / math.max(rys, 6.0);
        final score = dx * dx + dy * dy;
        if (score <= 1 && score < bestScore) {
          bestScore = score;
          best = zone.id;
        }
      }
    }
    if (best != null) widget.onToggle(best);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: _onDrag,
            onTapUp: (d) => _onTap(d.localPosition),
            child: SizedBox(
              width: _width,
              height: _height,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      _path(_frame),
                      fit: BoxFit.fill,
                      gaplessPlayback: true,
                      filterQuality: FilterQuality.medium,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Text(
                          'ملفات صور المجسم ناقصة\n(assets/body)',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textGrey),
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: CustomPaint(
                        painter: _ZonesPainter(
                          angle: _frameAngle,
                          selected: widget.selectedIds,
                          zones: _zones,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.threed_rotation, size: 14, color: AppColors.textGrey),
            SizedBox(width: 4),
            Text('اسحب لتدوير المجسم',
                style: TextStyle(fontSize: 11, color: AppColors.textGrey)),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _ZoneChip(
              text: 'الجلد',
              icon: Icons.healing,
              selected: widget.selectedIds.contains('skin'),
              onTap: () => widget.onToggle('skin'),
            ),
            _ZoneChip(
              text: 'أعراض عامة',
              icon: Icons.device_thermostat,
              selected: widget.selectedIds.contains('general'),
              onTap: () => widget.onToggle('general'),
            ),
          ],
        ),
      ],
    );
  }
}

class _ZoneChip extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ZoneChip({
    required this.text,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: selected ? AppColors.primary : AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 15,
                color: selected ? Colors.white : AppColors.primary),
            const SizedBox(width: 6),
            Text(text,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: selected ? Colors.white : AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}

class _ZonesPainter extends CustomPainter {
  final double angle;
  final Set<String> selected;
  final List<_Zone> zones;

  const _ZonesPainter({
    required this.angle,
    required this.selected,
    required this.zones,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cosA = math.cos(angle);
    final sinA = math.sin(angle);
    final k = size.height / 720;
    final u = 640 * k;

    final fill = Paint()..color = AppColors.accent.withOpacity(.30);
    final stroke = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final dotFill = Paint()..color = Colors.white.withOpacity(.9);
    final dotRing = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final dotCore = Paint()..color = AppColors.primary;

    for (final zone in zones) {
      if (!zone.visible(cosA)) continue;
      final isSelected = selected.contains(zone.id);

      for (var i = 0; i < zone.parts.length; i++) {
        final e = zone.parts[i];
        final c = Offset(
          size.width / 2 + (e.x * cosA + e.z * sinA) * u,
          (680 - e.y * 640) * k,
        );
        final rxs =
            math.sqrt(math.pow(e.rx * cosA, 2) + math.pow(e.rz * sinA, 2)) *
                u;
        final rect = Rect.fromCenter(
            center: c, width: math.max(rxs, 4.0) * 2, height: e.ry * u * 2);

        if (isSelected) {
          canvas.drawOval(rect, fill);
          canvas.drawOval(rect, stroke);
        } else if (zone.dots.contains(i)) {
          canvas.drawCircle(c, 8, dotFill);
          canvas.drawCircle(c, 8, dotRing);
          canvas.drawCircle(c, 3, dotCore);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ZonesPainter old) => true;
}