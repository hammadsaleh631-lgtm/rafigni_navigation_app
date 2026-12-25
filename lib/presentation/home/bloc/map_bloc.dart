import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_event.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_state.dart';
import 'package:rafigni_navigation_app/domain/usecases/location_usecases.dart';
import 'package:rafigni_navigation_app/domain/usecases/auth_usecases.dart';
import 'package:rafigni_navigation_app/core/services/location_service.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final ObserveDriverLocationsUseCase observeDriverLocations;
  final UpdateDriverLocationUseCase updateDriverLocation;
  final LocationService locationService;
  final GetCurrentUserUseCase getCurrentUser;

  StreamSubscription? _driverLocationsSubscription;
  StreamSubscription? _userLocationSubscription;
  Timer? _locationUpdateTimer;

  MapBloc({
    required this.observeDriverLocations,
    required this.updateDriverLocation,
    required this.locationService,
    required this.getCurrentUser,
  }) : super(const MapState()) {
    on<MapSubscriptionRequested>(_onSubscriptionRequested);
    on<MapDriverLocationsUpdated>(_onDriverLocationsUpdated);
    on<MapUserLocationUpdated>(_onUserLocationUpdated);
    on<MapTrackingStarted>(_onTrackingStarted);
  }

  Future<void> _onSubscriptionRequested(
    MapSubscriptionRequested event,
    Emitter<MapState> emit,
  ) async {
    emit(state.copyWith(status: MapStatus.loading));

    // For milestone-based tracking, we just need to ensure markers are showing
    // No more real-time stream subscription for coordinates
    await _driverLocationsSubscription?.cancel();
    
    // Get current user location once for map centering
    try {
      final initialPosition = await locationService.getCurrentPosition()
          .timeout(const Duration(seconds: 5), onTimeout: () => null);
      if (initialPosition != null) {
        add(MapUserLocationUpdated(initialPosition.latitude, initialPosition.longitude));
      }
    } catch (_) {
      // GPS unavailable — continue with default Algiers position
    }

    emit(state.copyWith(status: MapStatus.success));
  }

  void _onDriverLocationsUpdated(
    MapDriverLocationsUpdated event,
    Emitter<MapState> emit,
  ) {
    emit(state.copyWith(driverLocations: event.locations));
  }

  void _onUserLocationUpdated(
    MapUserLocationUpdated event,
    Emitter<MapState> emit,
  ) {
    emit(state.copyWith(
      userLatitude: event.latitude,
      userLongitude: event.longitude,
    ));
  }

  Future<void> _onTrackingStarted(
    MapTrackingStarted event,
    Emitter<MapState> emit,
  ) async {
    // Continuous GPS tracking is DEPRECATED as per user request to save resources.
    // Progress will now be milestone-based.
  }

  @override
  Future<void> close() {
    _driverLocationsSubscription?.cancel();
    _userLocationSubscription?.cancel();
    _locationUpdateTimer?.cancel();
    return super.close();
  }
}
