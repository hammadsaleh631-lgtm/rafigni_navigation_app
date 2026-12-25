import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_bloc.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_event.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_state.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_button.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_text_field.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    if (_formKey.currentState!.validate()) {
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Passwords do not match"), backgroundColor: AppColors.error),
        );
        return;
      }
      context.read<AuthBloc>().add(
        AuthSignUpRequested(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          name: _nameController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.primary),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            context.go(AppRouter.homeScreen);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FadeInSlide(
                      direction: FadeInSlideDirection.ltr,
                      child: Text(
                        "Create\nAccount",
                        style: AppTextStyle.getStyle(36, FontWeight.w800, AppColors.onSurface),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 100),
                      direction: FadeInSlideDirection.ltr,
                      child: Text(
                        "Join the Oasis today",
                        style: AppTextStyle.getStyle(16, FontWeight.w500, AppColors.outline),
                      ),
                    ),
                    SizedBox(height: 32.h),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 200),
                      child: CustomTextField(
                        controller: _nameController,
                        label: "Full Name",
                        hint: "Enter your full name",
                        icon: Icons.person_outline,
                        validator: (val) => val != null && val.isEmpty ? "Name required" : null,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 300),
                      child: CustomTextField(
                        controller: _emailController,
                        label: "Email",
                        hint: "Enter your email",
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (val) => val != null && val.isEmpty ? "Email required" : null,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 400),
                      child: CustomTextField(
                        controller: _passwordController,
                        label: "Password",
                        hint: "Enter your password",
                        icon: Icons.lock_outline,
                        obscureText: true,
                        validator: (val) => val != null && val.isEmpty ? "Password required" : null,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 500),
                      child: CustomTextField(
                        controller: _confirmPasswordController,
                        label: "Confirm Password",
                        hint: "Re-enter your password",
                        icon: Icons.lock_outline,
                        obscureText: true,
                        validator: (val) => val != null && val.isEmpty ? "Confirmation required" : null,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    FadeInSlide(
                      delay: const Duration(milliseconds: 600),
                      child: CustomButton(
                        label: "Sign Up",
                        isLoading: isLoading,
                        onPressed: _onSignUp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
