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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthSignInRequested(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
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
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    height: 300.h,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: AppColors.goldenSaharaGradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    child: SafeArea(
                      child: Center(
                        child: FadeInSlide(
                          direction: FadeInSlideDirection.ttb,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.navigation_rounded, size: 60.sp, color: Colors.white),
                              SizedBox(height: 16.h),
                              Text(
                                "Rafigni",
                                style: AppTextStyle.getStyle(32, FontWeight.w800, Colors.white),
                              ),
                              Text(
                                "Enter the Oasis",
                                style: AppTextStyle.getStyle(16, FontWeight.w500, Colors.white.withOpacity(0.9)),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 24.h),
                        FadeInSlide(
                          delay: const Duration(milliseconds: 100),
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
                          delay: const Duration(milliseconds: 200),
                          child: CustomTextField(
                            controller: _passwordController,
                            label: "Password",
                            hint: "Enter your password",
                            icon: Icons.lock_outline,
                            obscureText: true,
                            validator: (val) => val != null && val.isEmpty ? "Password required" : null,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        FadeInSlide(
                          delay: const Duration(milliseconds: 300),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => context.push(AppRouter.passwordRecoveryScreen),
                              child: Text(
                                "Forgot Password?",
                                style: AppTextStyle.getStyle(14, FontWeight.w600, AppColors.primary),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 32.h),
                        FadeInSlide(
                          delay: const Duration(milliseconds: 400),
                          child: CustomButton(
                            label: "Login",
                            isLoading: isLoading,
                            onPressed: _onLogin,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        FadeInSlide(
                          delay: const Duration(milliseconds: 500),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "New to Rafigni? ",
                                style: TextStyle(color: AppColors.outline),
                              ),
                              GestureDetector(
                                onTap: () => context.push(AppRouter.signUpScreen),
                                child: Text(
                                  "Create Account",
                                  style: AppTextStyle.getStyle(14, FontWeight.w700, AppColors.primary),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
