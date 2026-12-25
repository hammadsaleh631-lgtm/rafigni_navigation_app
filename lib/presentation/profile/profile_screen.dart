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
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/profile_stat_card.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/settings_tile.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          GoRouter.of(context).go(AppRouter.loginScreen);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final userName = state is AuthAuthenticated
                ? (state.user.name ?? l10n.profileTraveler)
                : l10n.profileTraveler;
            final userEmail = state is AuthAuthenticated
                ? state.user.email
                : '';

            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 100.h), // Space for AppBar from MainShell
                  _buildProfileHeader(userName, userEmail, l10n),
                  SizedBox(height: 24.h),
                  _buildStatsRow(l10n),
                  SizedBox(height: 32.h),
                  _buildSettingsSection(context, l10n),
                  SizedBox(height: 16.h),
                  _buildDangerSection(context, l10n),
                  SizedBox(height: 32.h),
                  _buildAppVersion(),
                  SizedBox(height: 120.h), // Space for GlassNavBar
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader(String name, String email, AppLocalizations l10n) {
    return FadeInSlide(
      duration: const Duration(milliseconds: 600),
      child: Column(
        children: [
          // Avatar with gradient ring
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: AppColors.goldenSaharaGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.goldenSaharaGradient[0].withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 48.r,
              backgroundColor: AppColors.surfaceContainerHigh,
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : 'T',
                style: AppTextStyle.getStyle(
                  32.sp,
                  FontWeight.w900,
                  AppColors.onSurface,
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            name,
            style: AppTextStyle.getStyle(
              22.sp,
              FontWeight.w900,
              AppColors.onSurface,
            ),
          ),
          SizedBox(height: 4.h),
          if (email.isNotEmpty)
            Text(
              email,
              style: AppTextStyle.getStyle(
                14.sp,
                FontWeight.w500,
                AppColors.onSurfaceVariant,
              ),
            ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.verified_rounded,
                size: 16.sp,
                color: AppColors.tertiary,
              ),
              SizedBox(width: 4.w),
              Text(
                l10n.profileVerifiedMember,
                style: AppTextStyle.getStyle(
                  12.sp,
                  FontWeight.w700,
                  AppColors.tertiary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(AppLocalizations l10n) {
    return FadeInSlide(
      duration: const Duration(milliseconds: 800),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Row(
          children: [
            Expanded(
              child: ProfileStatCard(
                value: '0',
                label: l10n.profileTotalRides,
                icon: Icons.directions_car_rounded,
                gradientColors: AppColors.goldenSaharaGradient,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ProfileStatCard(
                value: '5.0',
                label: l10n.profileRating,
                icon: Icons.star_rounded,
                gradientColors: AppColors.mediterraneanBlueGradient,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ProfileStatCard(
                value: '0',
                label: l10n.profileKmTraveled,
                icon: Icons.speed_rounded,
                gradientColors: [AppColors.tertiary, AppColors.secondary],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, AppLocalizations l10n) {
    return FadeInSlide(
      duration: const Duration(milliseconds: 900),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.profileAccount,
              style: AppTextStyle.getStyle(
                13.sp,
                FontWeight.w800,
                AppColors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: AppColors.outlineVariant.withOpacity(0.1),
                ),
              ),
              child: Column(
                children: [
                  SettingsTile(
                    icon: Icons.person_outline_rounded,
                    title: l10n.profileEditProfile,
                    subtitle: l10n.profileEditProfileSubtitle,
                    onTap: () {},
                  ),
                  SettingsTile(
                    icon: Icons.shield_outlined,
                    title: l10n.profileVerification,
                    subtitle: l10n.profileVerificationSubtitle,
                    iconColor: AppColors.tertiary,
                    onTap: () => context.push(AppRouter.verificationScreen),
                  ),
                  SettingsTile(
                    icon: Icons.credit_card_rounded,
                    title: l10n.profilePaymentMethods,
                    subtitle: l10n.profilePaymentMethodsSubtitle,
                    iconColor: AppColors.secondary,
                    onTap: () {},
                  ),
                  SettingsTile(
                    icon: Icons.notifications_none_rounded,
                    title: l10n.profileNotifications,
                    subtitle: l10n.profileNotificationsSubtitle,
                    iconColor: AppColors.goldenSaharaGradient[0],
                    onTap: () {},
                  ),
                  SettingsTile(
                    icon: Icons.language_rounded,
                    title: l10n.profileLanguage,
                    subtitle: 'English',
                    trailing: Text(
                      'EN',
                      style: AppTextStyle.getStyle(
                        13.sp,
                        FontWeight.w700,
                        AppColors.primary,
                      ),
                    ),
                    onTap: () {},
                  ),
                  SettingsTile(
                    icon: Icons.help_outline_rounded,
                    title: l10n.profileHelpSupport,
                    showDivider: false,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDangerSection(BuildContext context, AppLocalizations l10n) {
    return FadeInSlide(
      duration: const Duration(milliseconds: 1000),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.profileSession,
              style: AppTextStyle.getStyle(
                13.sp,
                FontWeight.w800,
                AppColors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: AppColors.outlineVariant.withOpacity(0.1),
                ),
              ),
              child: Column(
                children: [
                  SettingsTile(
                    icon: Icons.logout_rounded,
                    title: l10n.profileLogOut,
                    isDanger: true,
                    showDivider: false,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          title: Text(
                            l10n.profileLogOutConfirmTitle,
                            style: AppTextStyle.getStyle(
                              18.sp,
                              FontWeight.w800,
                              AppColors.onSurface,
                            ),
                          ),
                          content: Text(
                            l10n.profileLogOutConfirmMessage,
                            style: AppTextStyle.getStyle(
                              14.sp,
                              FontWeight.w500,
                              AppColors.onSurfaceVariant,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: Text(
                                l10n.profileCancel,
                                style: AppTextStyle.getStyle(
                                  14.sp,
                                  FontWeight.w700,
                                  AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                                context.read<AuthBloc>().add(AuthSignOutRequested());
                              },
                              child: Text(
                                l10n.profileLogOut,
                                style: AppTextStyle.getStyle(
                                  14.sp,
                                  FontWeight.w700,
                                  AppColors.error,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppVersion() {
    return Text(
      'Rafigni v1.0.0',
      style: AppTextStyle.getStyle(
        12.sp,
        FontWeight.w500,
        AppColors.outlineVariant,
      ),
    );
  }
}
