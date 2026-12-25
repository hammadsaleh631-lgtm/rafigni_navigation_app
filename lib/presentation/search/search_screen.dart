import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/energy_search_card.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/filter_capsule.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/ride_result_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_bloc.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_event.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_state.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/bento_tile.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/skeleton_ride_result_card.dart';
import 'package:rafigni_navigation_app/core/services/haptic_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = [
    'All',
    'Shared',
    'Private',
    'Luxury',
    'Women Only',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24.w, 24.h, 0, 8.h),
              child: _buildFilterRow(),
            ),
          ),
          BlocBuilder<RideBloc, RideState>(
            builder: (context, state) {
              if (state.searchStatus == RideBlocStatus.initial && state.searchResults.isEmpty) {
                return SliverToBoxAdapter(child: _buildBentoSuggestions());
              }
              return const SliverToBoxAdapter(child: SizedBox());
            },
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            sliver: SliverToBoxAdapter(child: _buildResultsHeader()),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
            sliver: _buildResultsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 520.h,
      pinned: true,
      stretch: true,
      backgroundColor: const Color(
        0xFF3A86FF,
      ), // Matching the end of the gradient for seamless transition
      elevation: 0,
      leading: IconButton(
        onPressed: () {
          HapticService.light();
          context.pop();
        },
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
      ),
      title: Text(
        'Search Rides',
        style: AppTextStyle.getStyle(20.sp, FontWeight.w900, Colors.white),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.mediterraneanBlueGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(24.w, 50.h, 24.w, 0),
              child: Column(
                children: [
                  FadeInSlide(
                    duration: const Duration(milliseconds: 800),
                    child: Hero(
                      tag: 'search_card',
                      child: Material(
                        type: MaterialType.transparency,
                        child: EnergySearchCard(
                          onSearch: (origin, destination, date, seats) {
                            HapticService.medium();
                            context.read<RideBloc>().add(
                                  RideSearchRequested(
                                    origin: origin,
                                    destination: destination,
                                  ),
                                );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _filters.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final filter = _filters[index];
          return FilterCapsule(
            label: filter,
            isSelected: _selectedFilter == filter,
            onTap: () => setState(() => _selectedFilter = filter),
          );
        },
      ),
    );
  }

  Widget _buildResultsHeader() {
    return BlocBuilder<RideBloc, RideState>(
      builder: (context, state) {
        String count = '0';
        if (state.searchStatus == RideBlocStatus.success) {
          count = state.searchResults.length.toString();
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                '$count rides found',
                style: AppTextStyle.getStyle(18.sp, FontWeight.w900, AppColors.onSurface),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              'Sort by: Recommended',
              style: AppTextStyle.getStyle(14.sp, FontWeight.w600, AppColors.primary),
            ),
          ],
        );
      },
    );
  }

  Widget _buildResultsList() {
    return BlocConsumer<RideBloc, RideState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.successMessage!), backgroundColor: Colors.green),
          );
        } else if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        if (state.searchStatus == RideBlocStatus.loading) {
          return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: const SkeletonRideResultCard(),
              ),
              childCount: 3,
            ),
          );
        }

        if (state.searchStatus == RideBlocStatus.success) {
          if (state.searchResults.isEmpty) {
            return SliverFillRemaining(
              child: Center(
                child: Text(
                  'No rides matching your search.',
                  style: AppTextStyle.getStyle(14.sp, FontWeight.w500, AppColors.onSurfaceVariant),
                ),
              ),
            );
          }

          return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final ride = state.searchResults[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: FadeInSlide(
                    duration: Duration(milliseconds: 400 + (index * 100)),
                    direction: FadeInSlideDirection.btt,
                    child: RideResultCard(
                      driverName: ride.driverName ?? 'Driver',
                      driverImageUrl: ride.driverAvatarUrl ?? 'https://i.pravatar.cc/150?img=${index + 10}',
                      price: '${ride.price.toInt()} DA',
                      time: '${ride.departureTime.hour}:${ride.departureTime.minute.toString().padLeft(2, '0')}',
                      availableSeats: ride.availableSeats,
                      rating: 4.8, 
                      onBook: () {
                        context.read<RideBloc>().add(
                              RideBookRequested(rideId: ride.id, seats: 1),
                            );
                      },
                      onTap: () => context.push(AppRouter.rideDetails, extra: ride),
                    ),
                  ),
                );
              },
              childCount: state.searchResults.length,
            ),
          );
        }

        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
  Widget _buildBentoSuggestions() {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular Destinations',
            style: AppTextStyle.getStyle(18.sp, FontWeight.w900, AppColors.onSurface),
          ),
          SizedBox(height: 16.h),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12.w,
            crossAxisSpacing: 12.w,
            childAspectRatio: 1.2,
            children: [
              _buildBentoItem('Algiers', 'https://images.unsplash.com/photo-1549117621-c423871465bc?q=80&w=400'),
              _buildBentoItem('Oran', 'https://images.unsplash.com/photo-1578328819058-b69f3a3b0f6b?q=80&w=400'),
              _buildBentoItem('Constantine', 'https://images.unsplash.com/photo-1598454444233-9df3162599c7?q=80&w=400'),
              _buildBentoItem('Annaba', 'https://images.unsplash.com/photo-1545127398-14699f92334b?q=80&w=400'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBentoItem(String city, String url) {
    return GestureDetector(
      onTap: () {
        HapticService.light();
        context.read<RideBloc>().add(RideSearchRequested(origin: 'Current Location', destination: city));
      },
      child: BentoTile(
        imageUrl: url,
        overlayGradient: LinearGradient(
          colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              city,
              style: AppTextStyle.getStyle(16.sp, FontWeight.w800, Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
