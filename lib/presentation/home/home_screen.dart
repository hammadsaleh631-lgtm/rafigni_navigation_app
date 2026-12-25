import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_fab.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/energy_search_card.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/stats_glass_card.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/trending_route_card.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/skeleton_trending_card.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/rafigni_map.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_state.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_state.dart';
import 'package:rafigni_navigation_app/core/enums/user_role.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/role_switcher.dart';
import 'package:rafigni_navigation_app/core/services/haptic_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_bloc.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_event.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_state.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_event.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final rideBloc = context.read<RideBloc>();
    if (rideBloc.state.trendingRides.isEmpty) {
      rideBloc.add(RideFetchRequested());
    }
    final mapBloc = context.read<MapBloc>();
    if (mapBloc.state.status == MapStatus.initial) {
      mapBloc.add(MapSubscriptionRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocBuilder<RoleBloc, RoleState>(
        builder: (context, roleState) {
          final isDriver = roleState.activeRole == UserRole.driver;
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildHeroSection(context, isDriver),
                if (!isDriver) ...[
                  _buildMapSection(),
                  SizedBox(height: 48.h),
                  _buildTrendingSection(),
                ] else ...[
                  _buildDriverSection(),
                ],
                SizedBox(height: 120.h), // Space for GlassNavBar
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: null, // Handled by MainShell
      floatingActionButton: CustomFAB(
        onPressed: () {
          HapticService.light();
          context.push(AppRouter.createRideScreen);
        },
        icon: Icons.add,
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, bool isDriver) {
    final l10n = AppLocalizations.of(context)!;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Responsive Background - Height is fixed and optimized for standard mobile viewports
        Container(
          width: double.infinity,
          height: 380.h,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.mediterraneanBlueGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
        ),

        // Content Layer - Follows natural Column flow to prevent overlapping text
        SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Spacer(),
                    const RoleSwitcher(),
                  ],
                ),
                SizedBox(height: 10.h),
                FadeInSlide(
                  duration: const Duration(milliseconds: 800),
                  child: Text(
                    l10n.whereToNext,
                    style: AppTextStyle.getStyle(
                      38.sp,
                      FontWeight.w900,
                      Colors.white,
                    ).copyWith(height: 1.1),
                  ),
                ),
                SizedBox(height: 10.h),
                FadeInSlide(
                  duration: const Duration(milliseconds: 1000),
                  child: Text(
                    l10n.discoverTravel,
                    style: AppTextStyle.getStyle(
                      14.sp,
                      FontWeight.w500,
                      Colors.white.withOpacity(0.8),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                // Search Card naturally follows the text, avoiding overlaps
                FadeInSlide(
                  duration: const Duration(milliseconds: 1200),
                  child: Hero(
                    tag: 'search_card',
                    child: Material(
                      type: MaterialType.transparency,
                      child: EnergySearchCard(
                        onSearch: (origin, destination, date, seats) {
                          HapticService.medium();
                          context.push(AppRouter.searchScreen);
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMapSection() {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.activeRoutesNearYou,
                      style: AppTextStyle.getStyle(
                        22.sp,
                        FontWeight.w900,
                        AppColors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      l10n.realTimeAvailability,
                      style: AppTextStyle.getStyle(
                        13.sp,
                        FontWeight.w500,
                        AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              InkWell(
                onTap: () => HapticService.selection(),
                child: Text(
                  l10n.viewFullMap,
                  style: AppTextStyle.getStyle(
                    13.sp,
                    FontWeight.bold,
                    AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              BlocBuilder<MapBloc, MapState>(
                builder: (context, state) {
                  return RafigniMap(
                    initialLat: state.userLatitude,
                    initialLng: state.userLongitude,
                    isLoading: state.status == MapStatus.loading,
                  );
                },
              ),
              BlocBuilder<RideBloc, RideState>(
                builder: (context, state) {
                  List<String> avatars = [];
                  if (state.trendingStatus == RideBlocStatus.success && state.trendingRides.isNotEmpty) {
                      avatars = state.trendingRides
                          .take(3)
                          .map((r) => r.driverAvatarUrl ?? 'https://i.pravatar.cc/150?img=11')
                          .toList();
                  }
                  
                  if (avatars.isEmpty) {
                    avatars = [
                      'https://i.pravatar.cc/150?img=11',
                      'https://i.pravatar.cc/150?img=5',
                      'https://i.pravatar.cc/150?img=12',
                    ];
                  }

                  return Padding(
                    padding: EdgeInsets.all(16.w),
                    child: StatsGlassCard(
                      title: l10n.activeHub,
                      avatarUrls: avatars,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingSection() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.trendingDestinations,
                style: AppTextStyle.getStyle(
                  24,
                  FontWeight.w900,
                  AppColors.onSurface,
                ),
              ),
              Text(
                l10n.frequentConnections,
                style: AppTextStyle.getStyle(
                  14,
                  FontWeight.w500,
                  AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        BlocBuilder<RideBloc, RideState>(
          builder: (context, state) {
            if (state.trendingStatus == RideBlocStatus.loading && state.trendingRides.isEmpty) {
              return SizedBox(
                height: 380.h,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 3,
                  itemBuilder: (_, __) => const SkeletonTrendingCard(),
                ),
              );
            }
            if (state.trendingStatus == RideBlocStatus.success || state.trendingRides.isNotEmpty) {
              if (state.trendingRides.isEmpty) {
                return Center(
                  child: Text(
                    l10n.noRidesFound,
                    style: AppTextStyle.getStyle(14, FontWeight.w500, AppColors.onSurfaceVariant),
                  ),
                );
              }
              return SizedBox(
                height: 380.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  clipBehavior: Clip.none,
                  itemCount: state.trendingRides.length,
                  separatorBuilder: (_, __) => SizedBox(width: 16.w),
                  itemBuilder: (context, index) {
                    final ride = state.trendingRides[index];
                    return TrendingRouteCard(
                      imageUrl: ride.driverAvatarUrl ?? 
                          'https://i.pravatar.cc/150?img=${index + 10}',
                      title: ride.destination,
                      from: ride.origin,
                      price: '${ride.price.toInt()} DA',
                      onTap: () {
                        HapticService.light();
                        context.push(AppRouter.rideDetails, extra: ride);
                      },
                    );
                  },
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }

  Widget _buildDriverSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          Text(
            "Driver Dashboard",
            style: AppTextStyle.getStyle(
              16.sp,
              FontWeight.w900,
              AppColors.onSurface,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            "Manage your trips and update milestones",
            style: AppTextStyle.getStyle(
              13.sp,
              FontWeight.w500,
              AppColors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 24.h),
          _buildDriverActionCard(
            title: "Create a New Ride",
            subtitle: "Define checkpoints and departure",
            icon: Icons.add_road_rounded,
            color: AppColors.primary,
            onTap: () {},
          ),
          SizedBox(height: 12.h),
          _buildDriverActionCard(
            title: "My Active Trips",
            subtitle: "Update progress for ongoing rides",
            icon: Icons.map_rounded,
            color: AppColors.secondary,
            onTap: () {},
          ),
          SizedBox(height: 12.h),
          _buildDriverActionCard(
            title: "Earnings & Stats",
            subtitle: "View your performance this week",
            icon: Icons.account_balance_wallet_rounded,
            color: AppColors.tertiary,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildDriverActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24.sp),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.getStyle(
                      16.sp,
                      FontWeight.w900,
                      AppColors.onSurface,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyle.getStyle(
                      13.sp,
                      FontWeight.w500,
                      AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.outlineVariant,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
