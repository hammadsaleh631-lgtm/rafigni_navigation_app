import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_button.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_text_field.dart';

class EnergySearchCard extends StatefulWidget {
  final Function(String origin, String destination, String date, int seats) onSearch;

  const EnergySearchCard({super.key, required this.onSearch});

  @override
  State<EnergySearchCard> createState() => _EnergySearchCardState();
}

class _EnergySearchCardState extends State<EnergySearchCard> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _seatsController = TextEditingController();

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _dateController.dispose();
    _seatsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(32.r),
        boxShadow: [AppColors.ambientShadowPrimary],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextField(
            controller: _fromController,
            label: 'From',
            hint: 'Algiers',
            prefixIcon: Icons.my_location,
          ),
          SizedBox(height: 16.h),
          CustomTextField(
            controller: _toController,
            label: 'To',
            hint: 'Oran',
            prefixIcon: Icons.location_on,
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: _dateController,
                  label: 'Date',
                  hint: 'Tomorrow',
                  prefixIcon: Icons.calendar_today,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: CustomTextField(
                  controller: _seatsController,
                  label: 'Seats',
                  hint: '1 Passenger',
                  prefixIcon: Icons.group,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          CustomButton(
            label: 'Search Rides',
            icon: Icons.search,
            onPressed: () => widget.onSearch(
              _fromController.text,
              _toController.text,
              _dateController.text,
              int.tryParse(_seatsController.text) ?? 1,
            ),
            type: CustomButtonType.primary,
            gradientStyle: CustomButtonGradient.goldenSahara,
          ),
        ],
      ),
    );
  }
}
