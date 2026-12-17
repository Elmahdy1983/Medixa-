import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/app_search_bar.dart';
import '../../shared/widgets/dev_next_button.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/status_tag.dart';
import '../booking/data/booking_cart.dart';
import '../booking/widgets/booking_header.dart';
import '../booking/widgets/filter_pill.dart';
import '../home/widgets/home_bottom_bar.dart';
import 'data/archive_item_model.dart';
import 'widgets/archive_tile.dart';

class ResultsArchiveScreen extends StatefulWidget {
  const ResultsArchiveScreen({super.key});

  @override
  State<ResultsArchiveScreen> createState() => _ResultsArchiveScreenState();
}

class _ResultsArchiveScreenState extends State<ResultsArchiveScreen> {
  ArchiveFilter _filter = ArchiveFilter.all;
  String _query = '';

  List<ArchiveItem> get _items => archiveItems
      .where((i) => i.matches(_filter) && i.matchesQuery(_query))
      .toList();

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _open(ArchiveItem item) {
    final report = item.report;
    if (report == null) {
      // TODO: افتحي تقرير الأرشيف القديم من الـ API
      _message('التقرير القديم هيتحمّل من الأرشيف قريباً');
      return;
    }
    Navigator.pushNamed(context, AppRoutes.reportDetails, arguments: report);
  }

  void _newBooking() {
    BookingCart.instance.reset();
    Navigator.pushNamed(context, AppRoutes.suggestedTests);
  }

  void _goHome() => Navigator.pushNamedAndRemoveUntil(
      context, AppRoutes.home, (_) => false);

  @override
  Widget build(BuildContext context) {
    final items = _items;

    return Scaffold(
      floatingActionButton: DevNextButton.maybe(
          () => Navigator.pushNamed(context, AppRoutes.account)),
      floatingActionButtonLocation: DevNextButton.location,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'أرشيف النتائج',
                  subtitle: 'سجل التقارير والمختبرات المعتمدة',
                  trailing: StatusTag(
                    text: '${archiveItems.length} تقارير',
                    icon: Icons.description_outlined,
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
                    AppSearchBar(
                      hint: 'ابحث باسم التحليل أو رقم الطلب...',
                      onChanged: (v) => setState(() => _query = v),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final f in ArchiveFilter.values)
                            Padding(
                              padding:
                                  const EdgeInsetsDirectional.only(end: 8),
                              child: FilterPill(
                                text: f.label,
                                selected: _filter == f,
                                solid: true,
                                onTap: () => setState(() => _filter = f),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 30),
                        child: Center(
                          child: Text('لا توجد نتائج مطابقة',
                              style: TextStyle(
                                  fontSize: 14, color: AppColors.textGrey)),
                        ),
                      )
                    else
                      for (final item in items)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ArchiveTile(
                            item: item,
                            onOpen: () => _open(item),
                            onDownload: () => _message(
                                'جاري تحميل تقرير ${item.title}...'),
                          ),
                        ),
                    const SizedBox(height: 4),
                    const _Notice(),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
                child: GradientButton(
                  text: 'حجز تحاليل جديدة',
                  icon: Icons.add,
                  fontSize: 17,
                  colors: const [Color(0xFF2563EB), Color(0xFF0A87C9)],
                  onPressed: _newBooking,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: HomeBottomBar(
                    currentIndex: 1,
                    reversed: true,
                    onTap: (i) {
                      if (i == 0) _goHome();
                    },
                    onAssistant: () =>
                        Navigator.pushNamed(context, AppRoutes.disclaimer),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBCD2F7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Row(
            children: [
              Icon(Icons.info, size: 17, color: AppColors.accent),
              SizedBox(width: 8),
              Text('تنبيه طبي وأمني',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
            ],
          ),
          SizedBox(height: 6),
          Text(
            'النتائج المحفوظة للأغراض الإرشادية وتحتاج لتقييم طبيب مختص، بياناتك محمية بتشفير AES-256 ولطوارئ اتصل بالإسعاف (123).',
            style: TextStyle(
                fontSize: 13, height: 1.7, color: Color(0xFF4A5670)),
          ),
        ],
      ),
    );
  }
}