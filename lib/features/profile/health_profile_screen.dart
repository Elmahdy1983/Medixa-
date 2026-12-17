import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/validators.dart';
import '../../shared/widgets/app_back_button.dart';
import '../../shared/widgets/custom_button.dart';
import 'widgets/disease_chips.dart';
import 'widgets/gender_toggle.dart';
import 'widgets/profile_date_field.dart';
import 'widgets/profile_style.dart';
import 'widgets/profile_text_field.dart';

class HealthProfileScreen extends StatefulWidget {
  const HealthProfileScreen({super.key});

  @override
  State<HealthProfileScreen> createState() => _HealthProfileScreenState();
}

class _HealthProfileScreenState extends State<HealthProfileScreen> {
  static const _none = 'لا يوجد';
  static const _genders = ['ذكر', 'أنثى'];
  static const _diseaseRows = [
    [DiseaseOption('سكر', 93), DiseaseOption('ضغط', 93), DiseaseOption('ربو', 78)],
    [DiseaseOption('حساسية', 146), DiseaseOption(_none, 108)],
  ];

  final _formKey = GlobalKey<FormState>();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _otherDiseases = TextEditingController();
  final Set<String> _diseases = {};
  DateTime? _birth;
  String _gender = _genders.first;

  @override
  void dispose() {
    _height.dispose();
    _weight.dispose();
    _otherDiseases.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birth ?? DateTime(now.year - 25),
      firstDate: DateTime(1920),
      lastDate: now,
    );
    if (picked != null) setState(() => _birth = picked);
  }

  void _toggleDisease(String disease) {
    setState(() {
      if (disease == _none) {
        _diseases
          ..clear()
          ..add(_none);
      } else {
        _diseases.remove(_none);
        if (!_diseases.add(disease)) _diseases.remove(disease);
      }
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_birth == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('اختر تاريخ الميلاد')));
      return;
    }
    // TODO: ابعتي بيانات الصحة للـ API
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
  }

  List<TextInputFormatter> get _numbersOnly => [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBackButton(size: 26),
              const SizedBox(height: 4),
              const Center(
                child: Text('أخبرنا القليل عن صحتك',
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark)),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text('هذه المعلومات تساعدنا في تحليل نتائجك بدقة أكبر',
                    style: TextStyle(fontSize: 13, color: AppColors.textDark)),
              ),
              const SizedBox(height: 22),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProfileDateField(
                          label: 'تاريخ الميلاد',
                          hint: 'يوم / شهر / سنة',
                          value: _birth,
                          onTap: _pickDate,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ProfileTextField(
                                label: 'الطول (سم)',
                                hint: 'مثال: 175',
                                controller: _height,
                                keyboardType: TextInputType.number,
                                inputFormatters: _numbersOnly,
                                validator: Validators.height,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: ProfileTextField(
                                label: 'الوزن (كجم)',
                                hint: 'مثال: 70',
                                controller: _weight,
                                keyboardType: TextInputType.number,
                                inputFormatters: _numbersOnly,
                                validator: Validators.weight,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const ProfileLabel('الجنس'),
                        const SizedBox(height: 6),
                        GenderToggle(
                          options: _genders,
                          value: _gender,
                          onChanged: (g) => setState(() => _gender = g),
                        ),
                        const SizedBox(height: 14),
                        const ProfileLabel('الأمراض المزمنة'),
                        const SizedBox(height: 8),
                        DiseaseChips(
                          rows: _diseaseRows,
                          selected: _diseases,
                          onToggle: _toggleDisease,
                        ),
                        const SizedBox(height: 14),
                        ProfileTextField(
                          label: 'أمراض أخرى',
                          hint: 'مثال: قلب أو كبد',
                          controller: _otherDiseases,
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: 'حفظ ومتابعة',
                height: 56,
                fontSize: 18,
                glow: true,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}