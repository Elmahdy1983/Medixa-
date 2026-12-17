import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/small_chip.dart';
import 'data/body_selection_model.dart';
import 'data/body_symptoms.dart';
import 'data/body_zone_model.dart';
import 'widgets/assistant_header.dart';
import 'widgets/body_3d_map.dart';
import 'widgets/red_flag_notice.dart';
import 'widgets/symptom_picker_card.dart';

enum _BodyView { front, back }

class BodySelectionScreen extends StatefulWidget {
  const BodySelectionScreen({super.key});

  @override
  State<BodySelectionScreen> createState() => _BodySelectionScreenState();
}

class _BodySelectionScreenState extends State<BodySelectionScreen> {
  final Set<String> _selected = {};

  /// الأعراض المختارة لكل منطقة (المفتاح = id المنطقة)
  final Map<String, Set<String>> _symptoms = {};
  _BodyView _view = _BodyView.front;

  /// المناطق المختارة (من الأمام والخلف) من غير تكرار
  List<BodyZoneModel> get _selectedZones {
    final seen = <String>{};
    final zones = <BodyZoneModel>[];
    for (final zone in [...bodyFrontZones, ...bodyBackZones]) {
      if (_selected.contains(zone.id) && seen.add(zone.id)) zones.add(zone);
    }
    return zones;
  }

  List<String> get _selectedLabels =>
      _selectedZones.map((z) => z.label).toList();

  /// الأعراض المختارة بترتيب المناطق وترتيبها في القايمة
  List<String> get _chosenSymptoms {
    final result = <String>[];
    for (final zone in _selectedZones) {
      final chosen = _symptoms[zone.id] ?? const <String>{};
      result.addAll(BodySymptoms.forZone(zone.id).where(chosen.contains));
    }
    return result;
  }

  void _toggleZone(String id) {
    setState(() {
      if (_selected.remove(id)) {
        _symptoms.remove(id);
      } else {
        _selected.add(id);
      }
    });
  }

  void _toggleSymptom(String zoneId, String symptom) {
    setState(() {
      final set = _symptoms.putIfAbsent(zoneId, () => <String>{});
      if (!set.remove(symptom)) set.add(symptom);
    });
  }

  void _clear() => setState(() {
        _selected.clear();
        _symptoms.clear();
      });

  void _start() => Navigator.pushNamed(
        context,
        AppRoutes.chat,
        arguments: BodySelection(
          areas: _selectedLabels,
          symptoms: _chosenSymptoms,
        ),
      );

  void _openEmergency() => Navigator.pushNamed(context, AppRoutes.emergency);

  @override
  Widget build(BuildContext context) {
    final labels = _selectedLabels;
    final hasRedFlag = _chosenSymptoms.any(BodySymptoms.redFlags.contains);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const AssistantHeader(
                title: 'تحديد مكان الألم',
                subtitle: 'متاح لمساعدتك',
                trailing: SmallChip(
                  text: 'الفحص الأولي',
                  icon: Icons.health_and_safety_outlined,
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _BodyCard(
                        view: _view,
                        onViewChanged: (v) => setState(() => _view = v),
                        selectedIds: _selected,
                        onToggle: _toggleZone,
                      ),
                      const SizedBox(height: 12),
                      _SelectedAreaCard(labels: labels, onClear: _clear),
                      if (_selectedZones.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        SymptomPickerCard(
                          zones: _selectedZones,
                          chosen: _symptoms,
                          onToggle: _toggleSymptom,
                        ),
                      ],
                      if (hasRedFlag) ...[
                        const SizedBox(height: 12),
                        RedFlagNotice(onEmergency: _openEmergency),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              CustomButton(
                text: 'تأكيد وبدء المساعد الذكي',
                fontSize: 17,
                onPressed: labels.isEmpty ? null : _start,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.lock_outline,
                      size: 12, color: AppColors.textGrey),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                        'بياناتك الطبية مشفرة وآمنة • الذكاء الاصطناعي جاهز للمساعدة.',
                        style:
                            TextStyle(fontSize: 11, color: AppColors.textGrey)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BodyCard extends StatelessWidget {
  final _BodyView view;
  final ValueChanged<_BodyView> onViewChanged;
  final Set<String> selectedIds;
  final ValueChanged<String> onToggle;

  const _BodyCard({
    required this.view,
    required this.onViewChanged,
    required this.selectedIds,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text('اضغط على الجزء الذي تشعر فيه بالألم في المجسم:',
                style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
          ),
          const SizedBox(height: 12),
          _ViewToggle(value: view, onChanged: onViewChanged),
          const SizedBox(height: 16),
          Body3DMap(
            selectedIds: selectedIds,
            onToggle: onToggle,
            facingBack: view == _BodyView.back,
            onFacingChanged: (back) =>
                onViewChanged(back ? _BodyView.back : _BodyView.front),
          ),
          const SizedBox(height: 14),
          const Text(
              'سيساعدنا هذا في توجيه الشات بوت لطرح الأسئلة المناسبة لحالتك.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  final _BodyView value;
  final ValueChanged<_BodyView> onChanged;
  const _ViewToggle({required this.value, required this.onChanged});

  Widget _item(String text, _BodyView v) {
    final selected = value == v;
    return GestureDetector(
      onTap: () => onChanged(v),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(text,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: selected ? AppColors.primary : AppColors.textGrey)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _item('الأمام', _BodyView.front),
          _item('الخلف', _BodyView.back),
        ],
      ),
    );
  }
}

class _SelectedAreaCard extends StatelessWidget {
  final List<String> labels;
  final VoidCallback onClear;
  const _SelectedAreaCard({required this.labels, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final hasSelection = labels.isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.my_location, size: 16, color: AppColors.primary),
              SizedBox(width: 6),
              Text('المنطقة المحددة',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.accessibility_new,
                    size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    hasSelection ? labels.join('، ') : 'لم يتم تحديد منطقة بعد',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            hasSelection ? FontWeight.bold : FontWeight.normal,
                        color: hasSelection
                            ? AppColors.textDark
                            : AppColors.textGrey),
                  ),
                ),
                if (hasSelection) SmallChip(text: 'مسح', onTap: onClear),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text('يمكنك تحديد أكثر من منطقة إذا لزم الأمر.',
              style: TextStyle(fontSize: 11, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}