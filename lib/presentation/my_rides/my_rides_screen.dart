import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/filter_capsule.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/ride_history_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_bloc.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_event.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_state.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';
import 'package:intl/intl.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';

class MyRidesScreen extends StatefulWidget {
  const MyRidesScreen({super.key});

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen> {
  String _selectedFilter = 'All';
  
  String _getFilterLabel(String filter, AppLocalizations l10n) {
    switch (filter) {
      case 'Upcoming': return l10n.filterUpcoming;
      case 'Completed': return l10n.filterCompleted;
      case 'Cancelled': return l10n.filterCancelled;
      default: return l10n.filterAll;
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<RideBloc>().add(RideMyRidesRequested());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80.h), // Space for AppBar from MainShell
            _buildHeader(l10n),
            SizedBox(height: 16.h),
            _buildFilterRow(l10n),
            SizedBox(height: 16.h),
            Expanded(child: _buildRidesList(l10n)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: FadeInSlide(
        duration: const Duration(milliseconds: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.myRidesTitle,
              style: AppTextStyle.getStyle(
                28.sp,
                FontWeight.w900,
                AppColors.onSurface,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              l10n.myRidesSubtitle,
              style: AppTextStyle.getStyle(
                14.sp,
                FontWeight.w500,
                AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterRow(AppLocalizations l10n) {
    final filters = ['All', 'Upcoming', 'Completed', 'Cancelled'];
    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: filters.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          final filter = filters[index];
          return FilterCapsule(
            label: _getFilterLabel(filter, l10n),
            isSelected: _selectedFilter == filter,
            onTap: () => setState(() => _selectedFilter = filter),
          );
        },
      ),
    );
  }

  Widget _buildRidesList(AppLocalizations l10n) {
    return BlocBuilder<RideBloc, RideState>(
      builder: (context, state) {
        if (state.myRidesStatus == RideBlocStatus.loading && state.myRides.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.myRidesStatus == RideBlocStatus.success || state.myRides.isNotEmpty) {
          final filteredRides = _getFilteredRides(state.myRides);

          if (filteredRides.isEmpty) {
            return _buildEmptyState(l10n);
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<RideBloc>().add(RideMyRidesRequested());
            },
            child: ListView.separated(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 120.h),
              clipBehavior: Clip.none,
              itemCount: filteredRides.length,
              separatorBuilder: (_, __) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final ride = filteredRides[index];
                return FadeInSlide(
                  duration: Duration(milliseconds: 400 + (index * 80)),
                  direction: FadeInSlideDirection.btt,
                  child: RideHistoryCard(
                    from: ride.origin,
                    to: ride.destination,
                    date: DateFormat('MMM dd, yyyy').format(ride.departureTime),
                    time: DateFormat('HH:mm').format(ride.departureTime),
                    price: '${ride.price.toInt()} DA',
                    driverName: ride.driverName ?? 'Driver',
                    driverImageUrl: ride.driverAvatarUrl ?? 'https://i.pravatar.cc/150?img=${index + 10}',
                    status: _getRideStatus(ride),
                    onTap: () => context.push(AppRouter.rideDetails, extra: ride),
                  ),
                );
              },
            ),
          );
        }

        if (state.myRidesStatus == RideBlocStatus.error && state.myRides.isEmpty) {
          return Center(child: Text(state.errorMessage ?? 'Error loading rides'));
        }

        return _buildEmptyState(l10n);
      },
    );
  }

  RideStatus _getRideStatus(RideEntity ride) {
    if (ride.departureTime.isAfter(DateTime.now())) {
      return RideStatus.upcoming;
    }
    return RideStatus.completed;
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: FadeInSlide(
        duration: const Duration(milliseconds: 600),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.route_rounded,
              size: 64.sp,
              color: AppColors.outlineVariant.withOpacity(0.4),
            ),
            SizedBox(height: 16.h),
            Text(
              l10n.noRidesFound,
              style: AppTextStyle.getStyle(
                18.sp,
                FontWeight.w800,
                AppColors.onSurface,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              l10n.noRidesFilterMessage(_getFilterLabel(_selectedFilter, l10n)),
              style: AppTextStyle.getStyle(
                13.sp,
                FontWeight.w500,
                AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<RideEntity> _getFilteredRides(List<RideEntity> rides) {
    if (_selectedFilter == 'All') return rides;
    return rides.where((r) {
      final status = _getRideStatus(r);
      return status == _statusFromFilter(_selectedFilter);
    }).toList();
  }

  RideStatus _statusFromFilter(String filter) {
    switch (filter) {
      case 'Upcoming':
        return RideStatus.upcoming;
      case 'Cancelled':
        return RideStatus.cancelled;
      default:
        return RideStatus.completed;
    }
  }
}
