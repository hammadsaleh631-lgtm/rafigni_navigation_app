import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/enums/user_role.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_event.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_state.dart';
import 'package:rafigni_navigation_app/core/services/haptic_service.dart';

class RoleSwitcher extends StatelessWidget {
  const RoleSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RoleBloc, RoleState>(
      builder: (context, state) {
        final isDriver = state.activeRole == UserRole.driver;
        return Container(
          height: 48.h,
          width: 180.w,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Stack(
            children: [
              // Sliding Highlight
              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                alignment: isDriver ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 90.w,
                  height: 44.h,
                  margin: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(22.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        HapticService.light();
                        context.read<RoleBloc>().add(const RoleSwitched(UserRole.passenger));
                      },
                      child: Center(
                        child: Text(
                          'Passenger',
                          style: AppTextStyle.getStyle(
                            12.sp,
                            FontWeight.bold,
                            !isDriver ? Colors.white : Colors.white.withOpacity(0.7),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        HapticService.light();
                        context.read<RoleBloc>().add(const RoleSwitched(UserRole.driver));
                      },
                      child: Center(
                        child: Text(
                          'Driver',
                          style: AppTextStyle.getStyle(
                            12.sp,
                            FontWeight.bold,
                            isDriver ? Colors.white : Colors.white.withOpacity(0.7),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
