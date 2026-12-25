import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_bloc.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_event.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_state.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_button.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_text_field.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';

class PasswordRecoveryScreen extends StatefulWidget {
  const PasswordRecoveryScreen({super.key});

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}

class _PasswordRecoveryScreenState extends State<PasswordRecoveryScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onReset() {
    final email = _emailController.text.trim();
    if (email.isNotEmpty) {
      context.read<AuthBloc>().add(AuthPasswordResetRequested(email: email));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid email"), backgroundColor: AppColors.error),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text("Reset Password", style: AppTextStyle.getStyle(20, FontWeight.w700, AppColors.onSurface)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: const BackButton(color: AppColors.primary),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
            );
          }
        },
        builder: (context, state) {
          final isSent = state is AuthPasswordResetSent;
          final isLoading = state is AuthLoading;

          if (isSent) {
            return Center(
              child: FadeInSlide(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_outline, size: 80.sp, color: AppColors.primary),
                    SizedBox(height: 16.h),
                    Text(
                      "Recovery Email Sent",
                      style: AppTextStyle.getStyle(24, FontWeight.w800, AppColors.onSurface),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Please check your inbox.",
                      style: AppTextStyle.getStyle(16, FontWeight.w500, AppColors.outline),
                    ),
                  ],
                ),
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FadeInSlide(
                  child: CustomTextField(
                    controller: _emailController,
                    label: "Email Address",
                    hint: "Enter your registered email",
                    icon: Icons.email_outlined,
                  ),
                ),
                SizedBox(height: 32.h),
                FadeInSlide(
                  delay: const Duration(milliseconds: 100),
                  child: CustomButton(
                    label: "Send Reset Link",
                    isLoading: isLoading,
                    onPressed: _onReset,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
