import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_bloc.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_event.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_state.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_container.dart';
import 'package:intl/intl.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';
import 'package:rafigni_navigation_app/core/services/haptic_service.dart';

class RideDetailsScreen extends StatefulWidget {
  final RideEntity ride;

  const RideDetailsScreen({super.key, required this.ride});

  @override
  State<RideDetailsScreen> createState() => _RideDetailsScreenState();
}

class _RideDetailsScreenState extends State<RideDetailsScreen> {
  int _selectedSeats = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocListener<RideBloc, RideState>(
        listener: (context, state) {
          if (state.successMessage != null && state.myRidesStatus == RideBlocStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.successMessage!), backgroundColor: Colors.green),
            );
            Navigator.pop(context);
          } else if (state.errorMessage != null && state.myRidesStatus == RideBlocStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
            );
          }
        },
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDriverSection(),
                    SizedBox(height: 32.h),
                    _buildRouteSection(),
                    SizedBox(height: 32.h),
                    _buildPreferencesSection(),
                    SizedBox(height: 32.h),
                    _buildBookingSection(),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: _buildBottomAction(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?q=80&w=1000',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent, AppColors.surface],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
      leading: Padding(
        padding: EdgeInsets.all(8.w),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
    );
  }

  Widget _buildDriverSection() {
    return FadeInSlide(
      duration: const Duration(milliseconds: 400),
      child: GlassContainer(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32.r,
              backgroundImage: NetworkImage(widget.ride.driverAvatarUrl ?? 'https://i.pravatar.cc/150?img=5'),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.ride.driverName ?? 'Unknown Driver',
                    style: AppTextStyle.getStyle(18.sp, FontWeight.bold, AppColors.onSurface),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16.sp),
                      SizedBox(width: 4.w),
                      Text(
                        '4.8 (120 reviews)',
                        style: AppTextStyle.getStyle(14.sp, FontWeight.w500, AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.chat_bubble_outline_rounded, color: AppColors.primary),
              onPressed: () {
                context.push(
                  AppRouter.chatScreen,
                  extra: {
                    'userId': widget.ride.driverId,
                    'userName': widget.ride.driverName ?? 'Driver',
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteSection() {
    final l10n = AppLocalizations.of(context)!;
    final dateStr = DateFormat('EEEE, MMM d').format(widget.ride.departureTime);
    final timeStr = DateFormat('HH:mm').format(widget.ride.departureTime);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.tripInformation,
            style: AppTextStyle.getStyle(20.sp, FontWeight.bold, AppColors.onSurface)),
        SizedBox(height: 16.h),
        Row(
          children: [
            Column(
              children: [
                Icon(Icons.radio_button_checked, color: AppColors.primary, size: 20.sp),
                Container(height: 40.h, width: 2, color: AppColors.outlineVariant),
                Icon(Icons.location_on, color: AppColors.orange, size: 20.sp),
              ],
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.ride.origin,
                      style: AppTextStyle.getStyle(16.sp, FontWeight.w600, AppColors.onSurface)),
                  SizedBox(height: 32.h),
                  Text(widget.ride.destination,
                      style: AppTextStyle.getStyle(16.sp, FontWeight.w600, AppColors.onSurface)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(timeStr, style: AppTextStyle.getStyle(16.sp, FontWeight.bold, AppColors.primary)),
                SizedBox(height: 32.h),
                Text('ETA: +4h',
                    style: AppTextStyle.getStyle(14.sp, FontWeight.w500, AppColors.onSurfaceVariant)),
              ],
            ),
          ],
        ),
        SizedBox(height: 24.h),
        Row(
          children: [
            Icon(Icons.calendar_today, size: 18.sp, color: AppColors.onSurfaceVariant),
            SizedBox(width: 8.w),
            Text(dateStr, style: AppTextStyle.getStyle(14.sp, FontWeight.w500, AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _buildPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Preferences', style: AppTextStyle.getStyle(20.sp, FontWeight.bold, AppColors.onSurface)),
        SizedBox(height: 16.h),
        Row(
          children: [
            _buildPrefTag(Icons.smoke_free, 'No Smoking'),
            SizedBox(width: 12.w),
            _buildPrefTag(Icons.pets, 'Pets Allowed'),
            SizedBox(width: 12.w),
            _buildPrefTag(Icons.music_note, 'Music OK'),
          ],
        ),
      ],
    );
  }

  Widget _buildPrefTag(IconData icon, String label) {
    return GlassContainer(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      borderRadius: 12.r,
      child: Row(
        children: [
          Icon(icon, size: 14.sp, color: AppColors.primary),
          SizedBox(width: 4.w),
          Text(label, style: AppTextStyle.getStyle(10.sp, FontWeight.w600, AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _buildBookingSection() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.selectSeats,
            style: AppTextStyle.getStyle(18.sp, FontWeight.bold, AppColors.onSurface)),
        SizedBox(height: 16.h),
        Row(
          children: List.generate(
            widget.ride.availableSeats,
            (index) => GestureDetector(
              onTap: () {
                HapticService.light();
                setState(() => _selectedSeats = index + 1);
              },
              child: Container(
                margin: EdgeInsets.only(right: 12.w),
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  color: _selectedSeats == index + 1 ? AppColors.primary : Colors.transparent,
                  border: Border.all(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: AppTextStyle.getStyle(
                        16.sp, FontWeight.bold, _selectedSeats == index + 1 ? Colors.white : AppColors.primary),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomAction() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))
        ],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.totalPrice,
                  style: AppTextStyle.getStyle(12.sp, FontWeight.w500, AppColors.onSurfaceVariant)),
              Text(
                '${(widget.ride.price * _selectedSeats).toInt()} DA',
                style: AppTextStyle.getStyle(24.sp, FontWeight.w900, AppColors.primary),
              ),
            ],
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                HapticService.medium();
                context.read<RideBloc>().add(
                      RideBookRequested(rideId: widget.ride.id, seats: _selectedSeats),
                    );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
              ),
              child: Text(l10n.confirmBooking,
                  style: AppTextStyle.getStyle(16.sp, FontWeight.bold, Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
