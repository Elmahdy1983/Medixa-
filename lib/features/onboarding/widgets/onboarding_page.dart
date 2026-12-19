import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/onboarding_model.dart';
import 'onboarding_chip.dart';
import 'onboarding_image.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingModel data;
  const OnboardingPage({super.key, required this.data});

  /// ضلع الإطار = 77.8% من عرض الشاشة
  static const _sideFactor = .778;

  /// تكبير الصورة جوه الإطار (الزيادة بتتقص). 1.0 = زي ما هي
  static const _imageZoom = 1.18;

  /// المسافة بين شريط (١ من ٣ / تخطي) وأعلى الإطار
  static const _topGap = 28.0;

  /// ارتفاع العنوان + الوصف + الشيب (لو الشاشة قصيرة الإطار بيصغر لوحده)
  static const _textBlockHeight = 245.0;
  static const _minSide = 160.0;

  /// ألوان عناوين الـ Figma للشاشتين التانية والتالتة
  static const _titleBlue = Color(0xFF003884);
  static const _titleBlack = Color(0xFF181818);

  List<InlineSpan> _titleSpans() {
    final parts = data.titleParts;
    if (parts != null) {
      return [
        for (final p in parts)
          TextSpan(
            text: p.text,
            style: TextStyle(color: p.blue ? _titleBlue : _titleBlack),
          ),
      ];
    }
    return [
      TextSpan(text: data.titleStart),
      if (data.highlight.isNotEmpty)
        TextSpan(
            text: data.highlight,
            style: const TextStyle(color: AppColors.primary)),
      TextSpan(text: data.titleEnd),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final side = math.max(
          _minSide,
          math.min(
            c.maxWidth * _sideFactor,
            c.maxHeight - _topGap - _textBlockHeight,
          ),
        );

        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: _topGap),
              OnboardingImage(
                asset: data.image,
                side: side,
                zoom: _imageZoom,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 28, 28, 8),
                child: Column(
                  children: [
                    // FittedBox: العنوان يفضل على سطر واحد، ولو الشاشة
                    // ضيقة يصغر لوحده بدل ما يتكسر
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text.rich(
                        TextSpan(
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              height: 1.4,
                              color: AppColors.textBlack),
                          children: _titleSpans(),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // FittedBox: لو الشاشة ضيقة النص يصغر شوية بدل ما
                    // السطر يتكسر، فتقسيم السطور يفضل زي الـ Figma
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(data.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 16,
                              height: 1.9,
                              color: AppColors.textGrey)),
                    ),
                    const SizedBox(height: 18),
                    OnboardingChip(text: data.chip),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}