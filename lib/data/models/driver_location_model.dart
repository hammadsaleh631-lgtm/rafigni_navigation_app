import 'package:rafigni_navigation_app/domain/entities/driver_location_entity.dart';

class DriverLocationModel extends DriverLocationEntity {
  const DriverLocationModel({
    required super.driverId,
    required super.latitude,
    required super.longitude,
    required super.updatedAt,
  });

  factory DriverLocationModel.fromJson(Map<String, dynamic> json) {
    return DriverLocationModel(
      driverId: json['driver_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driver_id': driverId,
      'latitude': latitude,
      'longitude': longitude,
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
