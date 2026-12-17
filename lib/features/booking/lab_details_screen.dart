import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/status_tag.dart';
import 'data/booking_cart.dart';
import 'data/booking_lab_model.dart';
import 'data/test_model.dart';
import 'widgets/booking_header.dart';
import 'widgets/cart_bar.dart';
import 'widgets/catalog_test_tile.dart';
import 'widgets/category_chips.dart';
import 'widgets/lab_header_card.dart';
import 'widgets/test_search_bar.dart';

class LabDetailsScreen extends StatefulWidget {
  const LabDetailsScreen({super.key});

  @override
  State<LabDetailsScreen> createState() => _LabDetailsScreenState();
}

class _LabDetailsScreenState extends State<LabDetailsScreen> {
  final _cart = BookingCart.instance;
  TestCategory _category = TestCategory.suggested;
  String _query = '';

  bool _matchesCategory(TestModel t) {
    if (_category == TestCategory.all) return true;
    if (_category == TestCategory.suggested) return t.suggested;
    return t.category == _category;
  }

  bool _matchesQuery(TestModel t) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return t.name.toLowerCase().contains(q) ||
        t.englishName.toLowerCase().contains(q);
  }

  List<TestModel> _filtered({required bool suggested}) => allTests
      .where((t) =>
          t.suggested == suggested && _matchesCategory(t) && _matchesQuery(t))
      .toList();

  Widget _tile(TestModel test) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: CatalogTestTile(
          test: test,
          selected: _cart.contains(test),
          onToggle: () => _cart.toggle(test),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final BookingLab lab = _cart.lab ?? bookingLabs.first;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: _cart,
            builder: (context, _) {
              final suggestedItems = _filtered(suggested: true);
              final extraItems = _filtered(suggested: false);

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: BookingHeader(
                      title: 'صفحة المعمل',
                      trailing: lab.homeVisit
                          ? const StatusTag(
                              text: 'متاح للزيارة المنزلية',
                              icon: Icons.home_outlined,
                              tone: TagTone.success,
                            )
                          : null,
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                      children: [
                        LabHeaderCard(lab: lab),
                        const SizedBox(height: 12),
                        TestSearchBar(
                          onChanged: (v) => setState(() => _query = v),
                        ),
                        const SizedBox(height: 12),
                        CategoryChips(
                          selected: _category,
                          onChanged: (c) => setState(() => _category = c),
                        ),
                        const SizedBox(height: 16),
                        if (suggestedItems.isNotEmpty) ...[
                          const _SectionTitle(
                            title: 'مقترحة من المساعد الذكي',
                            subtitle: 'يمكنك الإضافة أو البحث عن أي تحليل آخر',
                            showPlus: true,
                          ),
                          const SizedBox(height: 10),
                          for (final t in suggestedItems) _tile(t),
                          const SizedBox(height: 8),
                        ],
                        if (extraItems.isNotEmpty) ...[
                          _SectionTitle(
                            title: 'تحاليل إضافية من الفهرس العام',
                            actionText: 'تصفح الفئات',
                            onAction: () =>
                                setState(() => _category = TestCategory.all),
                          ),
                          const SizedBox(height: 10),
                          for (final t in extraItems) _tile(t),
                        ],
                        if (suggestedItems.isEmpty && extraItems.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 30),
                            child: Center(
                              child: Text('لا توجد نتائج مطابقة',
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textGrey)),
                            ),
                          ),
                      ],
                    ),
                  ),
                  CartBar(
                    count: _cart.count,
                    total: _cart.total,
                    onViewCart: _cart.isEmpty
                        ? null
                        : () => Navigator.pushNamed(context, AppRoutes.cart),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionText;
  final VoidCallback? onAction;
  final bool showPlus;

  const _SectionTitle({
    required this.title,
    this.subtitle,
    this.actionText,
    this.onAction,
    this.showPlus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
        if (subtitle != null) ...[
          const SizedBox(width: 8),
          Expanded(
            child: Text(subtitle!,
                style: const TextStyle(
                    fontSize: 11, color: AppColors.textGrey)),
          ),
        ] else
          const Spacer(),
        if (showPlus) ...[
          const SizedBox(width: 8),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: const Color(0xFFE6EEFF),
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: const Color(0xFFBCD2F7)),
            ),
            child: const Icon(Icons.add, size: 16, color: AppColors.accent),
          ),
        ],
        if (actionText != null)
          GestureDetector(
            onTap: onAction,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(actionText!,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent)),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward,
                    size: 14, color: AppColors.accent),
              ],
            ),
          ),
      ],
    );
  }
}