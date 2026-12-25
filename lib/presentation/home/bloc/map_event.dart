import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/domain/entities/driver_location_entity.dart';

abstract class MapEvent extends Equatable {
  const MapEvent();

  @override
  List<Object?> get props => [];
}

class MapSubscriptionRequested extends MapEvent {}

class MapDriverLocationsUpdated extends MapEvent {
  final List<DriverLocationEntity> locations;

  const MapDriverLocationsUpdated(this.locations);

  @override
  List<Object?> get props => [locations];
}

class MapUserLocationUpdated extends MapEvent {
  final double latitude;
  final double longitude;

  const MapUserLocationUpdated(this.latitude, this.longitude);

  @override
  List<Object?> get props => [latitude, longitude];
}

class MapTrackingStarted extends MapEvent {}
