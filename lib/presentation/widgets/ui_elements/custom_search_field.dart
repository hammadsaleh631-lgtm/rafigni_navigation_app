import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';

class CustomSearchField extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String> onChanged;
  final String hintText;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;

  const CustomSearchField({
    super.key,
    this.controller,
    required this.onChanged,
    this.hintText = 'Search...',
    this.suffixIcon,
    this.onSuffixIconPressed,
  });

  @override
  State<CustomSearchField> createState() => _CustomSearchFieldState();
}

class _CustomSearchFieldState extends State<CustomSearchField> {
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
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 800;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: EdgeInsets.symmetric(
        horizontal: isDesktop ? 24.w : 12.w,
        vertical: 12.h,
      ),
      decoration: BoxDecoration(
        color: _isFocused ? AppColors.surfaceContainerLowest : AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(9999),
        border: AppColors.ghostBorder(isFocus: _isFocused),
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,
        style: AppTextStyle.getStyle(14, FontWeight.w600, AppColors.onSurface),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: AppTextStyle.getStyle(14, FontWeight.w600, AppColors.outlineVariant),
          prefixIcon: Icon(
            Icons.search,
            color: _isFocused ? AppColors.secondary : AppColors.outlineVariant,
          ),
          suffixIcon: widget.suffixIcon != null
              ? IconButton(
                  icon: Icon(widget.suffixIcon, color: AppColors.primary),
                  onPressed: widget.onSuffixIconPressed,
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        ),
        onChanged: widget.onChanged,
      ),
    );
  }
}
