import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final Widget? prefix;
  final Widget? suffix;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.prefix,
    this.suffix,
    this.textAlign,
    this.textDirection,
    this.inputFormatters,
    this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  static const _fill = Color(0xFFF4F8FF);
  static const _hintColor = Color(0xFF9AA6BD);
  static const _radius = 14.0;

  bool _hidden = true;

  OutlineInputBorder _border(Color color, [double width = 1.3]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radius),
        borderSide: BorderSide(color: color, width: width),
      );

  Widget? _buildSuffix() {
    if (widget.isPassword) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _hidden = !_hidden),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Icon(
            _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            size: 20,
            color: AppColors.textGrey,
          ),
        ),
      );
    }
    return widget.suffix;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textBlack)),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && _hidden,
          keyboardType: widget.keyboardType,
          inputFormatters: widget.inputFormatters,
          validator: widget.validator,
          textAlign: widget.textAlign ?? TextAlign.start,
          textDirection: widget.textDirection,
          style: const TextStyle(fontSize: 14, color: AppColors.textBlack),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintTextDirection: widget.textDirection,
            hintStyle: const TextStyle(color: _hintColor, fontSize: 14),
            isDense: true,
            filled: true,
            fillColor: _fill,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            prefixIcon: widget.prefix,
            prefixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
            suffixIcon: _buildSuffix(),
            suffixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
            border: _border(AppColors.primary),
            enabledBorder: _border(AppColors.primary),
            focusedBorder: _border(AppColors.primary, 1.8),
            errorBorder: _border(Colors.red),
            focusedErrorBorder: _border(Colors.red, 1.8),
          ),
        ),
      ],
    );
  }
}