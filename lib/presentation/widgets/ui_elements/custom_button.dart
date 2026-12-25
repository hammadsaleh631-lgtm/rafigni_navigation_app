import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';

enum CustomButtonType { primary, secondary, danger, outlined }
enum CustomButtonGradient { goldenSahara, mediterraneanBlue }

class CustomButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final CustomButtonGradient gradientStyle;
  final bool expanded;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.gradientStyle = CustomButtonGradient.goldenSahara,
    this.expanded = true,
    this.isLoading = false,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() => _isPressed = true);
      HapticFeedback.lightImpact();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    BorderRadius pillRadius = BorderRadius.circular(9999);

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.isLoading ? null : widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.expanded ? double.infinity : null,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
          decoration: BoxDecoration(
            gradient: widget.type == CustomButtonType.primary ? _getGradient() : null,
            color: widget.type == CustomButtonType.secondary
                ? AppColors.secondaryContainer
                : widget.type == CustomButtonType.danger
                    ? AppColors.error.withOpacity(0.1)
                    : widget.type == CustomButtonType.outlined
                        ? Colors.transparent
                        : null,
            borderRadius: pillRadius,
            border: widget.type == CustomButtonType.outlined
                ? Border.all(color: AppColors.outlineVariant, width: 1.5)
                : null,
            boxShadow: widget.type == CustomButtonType.primary && widget.onPressed != null 
                ? [_getShadow()] 
                : null,
          ),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.isLoading)
          SizedBox(
            width: 20.w,
            height: 20.w,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: widget.type == CustomButtonType.primary ? Colors.white : AppColors.primary,
            ),
          )
        else ...[
          if (widget.icon != null) ...[
            Icon(
              widget.icon,
              size: 20.sp,
              color: _getTextColor(),
            ),
            SizedBox(width: 8.w),
          ],
          Text(
            widget.label,
            style: AppTextStyle.getStyle(14, FontWeight.w700, _getTextColor()),
          ),
        ],
      ],
    );
  }

  Color _getTextColor() {
    if (widget.onPressed == null && !widget.isLoading) {
      return AppColors.outline;
    }
    switch (widget.type) {
      case CustomButtonType.primary:
        return Colors.white;
      case CustomButtonType.secondary:
        return AppColors.onSecondaryContainer;
      case CustomButtonType.danger:
        return AppColors.error;
      case CustomButtonType.outlined:
        return AppColors.onSurface;
    }
  }

  LinearGradient _getGradient() {
    bool isGolden = widget.gradientStyle == CustomButtonGradient.goldenSahara;
    if (widget.onPressed == null && !widget.isLoading) {
      return LinearGradient(colors: [AppColors.surfaceContainerHigh, AppColors.surfaceContainerHighest]);
    }
    return LinearGradient(
      colors: isGolden ? AppColors.goldenSaharaGradient : AppColors.mediterraneanBlueGradient,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  BoxShadow _getShadow() {
    bool isGolden = widget.gradientStyle == CustomButtonGradient.goldenSahara;
    double opacity = _isPressed ? 0.15 : 0.3;
    double blur = _isPressed ? 8 : 15;
    
    return BoxShadow(
      color: (isGolden ? const Color(0xFFF4A261) : const Color(0xFF3A86FF)).withOpacity(opacity),
      blurRadius: blur,
      offset: _isPressed ? const Offset(0, 2) : const Offset(0, 5),
    );
  }
}
