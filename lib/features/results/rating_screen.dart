import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/dev_next_button.dart';
import '../../shared/widgets/emergency_footer.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/info_note.dart';
import '../../shared/widgets/status_tag.dart';
import '../booking/widgets/booking_header.dart';
import 'data/order_info.dart';
import 'widgets/feedback_note_card.dart';
import 'widgets/feedback_options_card.dart';
import 'widgets/rating_header_card.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  // الترتيب: كل صف بيتقري من اليمين للشمال زي التصميم
  static const _options = [
    'وضوح النتائج وPDF',
    'سهولة الحجز والسحب',
    'المجسم والشات بوت',
    'التوجيه للتخصص الطبي',
  ];

  final _note = TextEditingController();
  final Set<String> _selected = {_options[0], _options[1]};
  int _rating = 4;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _toggle(String option) {
    setState(() {
      if (!_selected.remove(option)) _selected.add(option);
    });
  }

  void _goHome() => Navigator.pushNamedAndRemoveUntil(
      context, AppRoutes.home, (_) => false);

  void _submit() {
    // TODO: ابعتي التقييم (_rating و_selected و_note.text) للـ API
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('شكراً لتقييمك!')));
    _goHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: DevNextButton.maybe(
          () => Navigator.pushNamed(context, AppRoutes.resultsArchive)),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'تقييم تجربة ميديكسا',
                  subtitle: 'بعد استلام نتائج طلب #${OrderInfo.id}',
                  trailing: const StatusTag(
                    text: 'رأيك يهمنا',
                    icon: Icons.favorite,
                    iconAtEnd: true,
                    tone: TagTone.info,
                    pill: true,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  children: [
                    RatingHeaderCard(
                      rating: _rating,
                      onChanged: (v) => setState(() => _rating = v),
                    ),
                    const SizedBox(height: 14),
                    FeedbackOptionsCard(
                      options: _options,
                      selected: _selected,
                      onToggle: _toggle,
                    ),
                    const SizedBox(height: 14),
                    FeedbackNoteCard(controller: _note),
                    const SizedBox(height: 14),
                    const InfoNote(
                      icon: Icons.shield_outlined,
                      boxedIcon: true,
                      textColor: Color(0xFF4A5670),
                      spans: [
                        TextSpan(
                            text:
                                'التقييم لتحسين الخدمة فقط ولا يُعد استشارة طبية. بياناتك محمية بتشفير AES-256 • لطوارئ اتصل بـ ('),
                        emergencyNumberSpan,
                        TextSpan(text: ').'),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: Column(
                  children: [
                    GradientButton(
                      text: 'إرسال التقييم',
                      icon: Icons.check,
                      fontSize: 17,
                      colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: _goHome,
                      child: const Text('تخطي والعودة للشاشة الرئيسية',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}