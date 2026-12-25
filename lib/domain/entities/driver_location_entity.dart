import 'package:equatable/equatable.dart';

class DriverLocationEntity extends Equatable {
  final String driverId;
  final double latitude;
  final double longitude;
  final DateTime updatedAt;

  const DriverLocationEntity({
    required this.driverId,
    required this.latitude,
    required this.longitude,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [driverId, latitude, longitude, updatedAt];
}
