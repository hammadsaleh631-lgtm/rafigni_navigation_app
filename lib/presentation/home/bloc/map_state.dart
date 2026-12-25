import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/domain/entities/driver_location_entity.dart';

enum MapStatus { initial, loading, success, failure }

class MapState extends Equatable {
  final MapStatus status;
  final List<DriverLocationEntity> driverLocations;
  final double? userLatitude;
  final double? userLongitude;
  final String? errorMessage;

  const MapState({
    this.status = MapStatus.initial,
    this.driverLocations = const [],
    this.userLatitude,
    this.userLongitude,
    this.errorMessage,
  });

  MapState copyWith({
    MapStatus? status,
    List<DriverLocationEntity>? driverLocations,
    double? userLatitude,
    double? userLongitude,
    String? errorMessage,
  }) {
    return MapState(
      status: status ?? this.status,
      driverLocations: driverLocations ?? this.driverLocations,
      userLatitude: userLatitude ?? this.userLatitude,
      userLongitude: userLongitude ?? this.userLongitude,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        driverLocations,
        userLatitude,
        userLongitude,
        errorMessage,
      ];
}
