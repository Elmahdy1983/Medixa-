import 'report_model.dart';

enum ArchiveStatus { ready, review, approved }

enum ArchiveCategory { blood, sugar }

enum ArchiveIconStyle { blue, amber, grey }

enum ArchiveFilter {
  all('الكل'),
  ready('جاهز للتحميل'),
  blood('تحاليل الدم'),
  sugar('السكر والتمثيل الغذائي');

  final String label;
  const ArchiveFilter(this.label);
}

class ArchiveItem {
  final String title;
  final String details;
  final ArchiveStatus status;
  final ArchiveCategory category;
  final ArchiveIconStyle iconStyle;

  /// التقرير اللي بيفتح لما نضغط على الكارت (null = مش متاح في التجربة)
  final ReportModel? report;

  const ArchiveItem({
    required this.title,
    required this.details,
    required this.status,
    required this.category,
    required this.iconStyle,
    this.report,
  });

  bool matches(ArchiveFilter filter) {
    switch (filter) {
      case ArchiveFilter.all:
        return true;
      case ArchiveFilter.ready:
        return status == ArchiveStatus.ready;
      case ArchiveFilter.blood:
        return category == ArchiveCategory.blood;
      case ArchiveFilter.sugar:
        return category == ArchiveCategory.sugar;
    }
  }

  bool matchesQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.toLowerCase().contains(q) || details.toLowerCase().contains(q);
  }
}

// TODO: استبدليها ببيانات الـ API
const archiveItems = [
  ArchiveItem(
    title: 'صورة دم كاملة (CBC)',
    details: 'طلب #MDX-4829 • اليوم • معامل المختبر',
    status: ArchiveStatus.ready,
    category: ArchiveCategory.blood,
    iconStyle: ArchiveIconStyle.blue,
    report: reportCbc,
  ),
  ArchiveItem(
    title: 'سكر الدم (Blood Sugar)',
    details: 'طلب #MDX-4829 • اليوم • معمل المختبر',
    status: ArchiveStatus.review,
    category: ArchiveCategory.sugar,
    iconStyle: ArchiveIconStyle.amber,
    report: reportFbs,
  ),
  ArchiveItem(
    title: 'صورة دم كاملة (CBC)',
    details: 'طلب #MDX-4610 • 14 أكتوبر • معامل المختبر',
    status: ArchiveStatus.approved,
    category: ArchiveCategory.blood,
    iconStyle: ArchiveIconStyle.grey,
  ),
  ArchiveItem(
    title: 'سكر الدم الصائم (FBS)',
    details: 'طلب #MDX-4495 • 02 سبتمبر • معامل المختبر',
    status: ArchiveStatus.approved,
    category: ArchiveCategory.sugar,
    iconStyle: ArchiveIconStyle.grey,
  ),
];