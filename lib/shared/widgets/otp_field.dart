import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class OtpField extends StatefulWidget {
  final int length;
  final ValueChanged<String> onChanged;
  const OtpField({super.key, this.length = 6, required this.onChanged});

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  late final List<TextEditingController> _c;
  late final List<FocusNode> _f;

  @override
  void initState() {
    super.initState();
    _c = List.generate(widget.length, (_) => TextEditingController());
    _f = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    for (final f in _f) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChange(int i, String v) {
    if (v.isNotEmpty && i < widget.length - 1) _f[i + 1].requestFocus();
    if (v.isEmpty && i > 0) _f[i - 1].requestFocus();
    widget.onChanged(_c.map((e) => e.text).join());
  }

  Widget _box(int i) {
    return SizedBox(
      height: 54,
      child: TextField(
        controller: _c[i],
        focusNode: _f[i],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        onChanged: (v) => _onChange(i, v),
        style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: const Color(0xFFF8FAFF),
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.accent, width: 2)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        children: [
          for (var i = 0; i < widget.length; i++) ...[
            Expanded(child: _box(i)),
            if (i != widget.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}