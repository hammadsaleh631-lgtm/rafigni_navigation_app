import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final IconData? prefixIcon;
  final TextInputType keyboardType;
  final bool obscureText;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final TextAlign textAlign;
  final String? errorText;
  final bool autofocus;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
    this.onSubmitted,
    this.onChanged,
    this.textAlign = TextAlign.start,
    this.errorText,
    this.autofocus = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty) ...[
          Padding(
            padding: EdgeInsets.only(left: 8.w, bottom: 8.h),
            child: Text(
              widget.label.toUpperCase(),
              style: AppTextStyle.getStyle(11, FontWeight.w700, AppColors.outlineVariant)
                  .copyWith(letterSpacing: 1.5),
            ),
          ),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _isFocused ? AppColors.surfaceContainerLowest : AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(9999),
            border: AppColors.ghostBorder(isFocus: _isFocused),
          ),
          child: TextFormField(
            controller: widget.controller,
            focusNode: _focusNode,
            style: AppTextStyle.getStyle(14, FontWeight.w600, AppColors.onSurface),
            keyboardType: widget.keyboardType,
            obscureText: widget.obscureText,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,
            validator: widget.validator,
            onFieldSubmitted: widget.onSubmitted,
            onChanged: widget.onChanged,
            textAlign: widget.textAlign,
            autofocus: widget.autofocus,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: AppTextStyle.getStyle(14, FontWeight.w600, AppColors.outlineVariant),
              prefixIcon: (widget.prefixIcon ?? widget.icon) != null
                  ? Icon(
                      widget.prefixIcon ?? widget.icon,
                      color: _isFocused ? AppColors.secondary : AppColors.outlineVariant,
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              errorText: widget.errorText,
            ),
          ),
        ),
      ],
    );
  }
}
