import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/segmented_toggle.dart';
import 'data/booking_cart.dart';
import 'data/booking_lab_model.dart';
import 'widgets/booking_header.dart';
import 'widgets/filter_pill.dart';
import 'widgets/header_chip.dart';
import 'widgets/lab_option_card.dart';
import 'widgets/selected_tests_summary.dart';

enum _LabFilter {
  nearest('الأقرب إليك'),
  topRated('الأعلى تقييماً'),
  openNow('مفتوح الآن');

  final String label;
  const _LabFilter(this.label);
}

class LabSelectionScreen extends StatefulWidget {
  const LabSelectionScreen({super.key});

  @override
  State<LabSelectionScreen> createState() => _LabSelectionScreenState();
}

class _LabSelectionScreenState extends State<LabSelectionScreen> {
  static const _visitLabels = ['زيارة الفرع', 'سحب منزلي'];

  final _cart = BookingCart.instance;
  VisitType _visit = VisitType.branch;
  _LabFilter _filter = _LabFilter.nearest;
  String? _selectedId;

  @override
  void initState() {
    super.initState();
    _visit = _cart.visitType;
    _selectedId = _cart.lab?.id ?? bookingLabs.first.id;
    _ensureSelection();
  }

  List<BookingLab> get _visibleLabs {
    var labs = bookingLabs
        .where((l) => _visit == VisitType.branch || l.homeVisit)
        .toList();
    if (_filter == _LabFilter.openNow) {
      labs = labs.where((l) => l.openToday).toList();
    }
    if (_filter == _LabFilter.topRated) {
      labs.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      labs.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    }
    return labs;
  }

  BookingLab? get _selectedLab {
    for (final lab in _visibleLabs) {
      if (lab.id == _selectedId) return lab;
    }
    return null;
  }

  /// لو المعمل المختار اختفى بسبب الفلتر، نختار أول معمل ظاهر
  void _ensureSelection() {
    final labs = _visibleLabs;
    if (labs.isEmpty) {
      _selectedId = null;
    } else if (!labs.any((l) => l.id == _selectedId)) {
      _selectedId = labs.first.id;
    }
  }

  void _onVisitChanged(int index) {
    setState(() {
      _visit = index == 0 ? VisitType.branch : VisitType.home;
      _ensureSelection();
    });
  }

  void _onFilterChanged(_LabFilter filter) {
    setState(() {
      _filter = filter;
      _ensureSelection();
    });
  }

  void _confirm() {
    final lab = _selectedLab;
    if (lab == null) return;
    _cart.chooseLab(lab, _visit);
    Navigator.pushNamed(context, AppRoutes.labDetails);
  }

  @override
  Widget build(BuildContext context) {
    final labs = _visibleLabs;

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: BookingHeader(
                  title: 'اختيار المعمل',
                  subtitle: 'المعامل المعتمدة القريبة منك',
                  trailing: HeaderChip(
                    text: 'المنصورة',
                    icon: Icons.location_on,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  children: [
                    SelectedTestsSummary(
                      tests: _cart.items,
                      onEdit: () => Navigator.maybePop(context),
                    ),
                    const SizedBox(height: 14),
                    SegmentedToggle(
                      labels: _visitLabels,
                      selectedIndex: _visit == VisitType.branch ? 0 : 1,
                      onChanged: _onVisitChanged,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final f in _LabFilter.values)
                          FilterPill(
                            text: f.label,
                            selected: _filter == f,
                            onTap: () => _onFilterChanged(f),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (labs.isEmpty)
                      const _EmptyLabs()
                    else
                      for (final lab in labs)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: LabOptionCard(
                            lab: lab,
                            selected: lab.id == _selectedId,
                            onTap: () => setState(() => _selectedId = lab.id),
                          ),
                        ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                child: GradientButton(
                  text: 'تحديد الموعد وتأكيد الحجز',
                  icon: Icons.arrow_back,
                  colors: AppGradients.action,
                  fontSize: 17,
                  onPressed: _selectedLab == null ? null : _confirm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyLabs extends StatelessWidget {
  const _EmptyLabs();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 30),
      child: Center(
        child: Text('لا توجد معامل مطابقة للاختيار الحالي',
            style: TextStyle(fontSize: 14, color: AppColors.textGrey)),
      ),
    );
  }
}