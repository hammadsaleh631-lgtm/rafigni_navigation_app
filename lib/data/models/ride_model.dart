import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';

class RideModel extends RideEntity {
  const RideModel({
    required super.id,
    required super.driverId,
    required super.origin,
    required super.destination,
    required super.departureTime,
    required super.price,
    required super.availableSeats,
    super.driverName,
    super.driverAvatarUrl,
    super.rideType,
    super.status,
    super.checkpoints = const [],
    super.currentCheckpointIndex = -1,
  });

  factory RideModel.fromJson(Map<String, dynamic> json) {
    return RideModel(
      id: json['id'] as String,
      driverId: json['driver_id'] as String,
      origin: json['origin'] as String,
      destination: json['destination'] as String,
      departureTime: DateTime.parse(json['departure_time'] as String),
      price: (json['price'] as num).toDouble(),
      availableSeats: json['available_seats'] as int,
      driverName: json['profiles']?['name'] as String?,
      driverAvatarUrl: json['profiles']?['avatar_url'] as String?,
      rideType: json['ride_type'] as String?,
      status: json['status'] as String?,
      checkpoints: (json['checkpoints'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      currentCheckpointIndex: json['current_checkpoint_index'] as int? ?? -1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'origin': origin,
      'destination': destination,
      'departure_time': departureTime.toIso8601String(),
      'price': price,
      'available_seats': availableSeats,
      'ride_type': rideType ?? 'shared',
      'status': status ?? 'scheduled',
      'checkpoints': checkpoints,
      'current_checkpoint_index': currentCheckpointIndex,
    };
  }
}

class RideRequestModel extends RideRequestEntity {
  const RideRequestModel({
    required super.id,
    required super.rideId,
    required super.passengerId,
    required super.seats,
    required super.status,
  });

  factory RideRequestModel.fromJson(Map<String, dynamic> json) {
    return RideRequestModel(
      id: json['id'] as String,
      rideId: json['ride_id'] as String,
      passengerId: json['passenger_id'] as String,
      seats: json['seats_requested'] as int? ?? json['seats'] as int? ?? 1,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ride_id': rideId,
      'passenger_id': passengerId,
      'seats_requested': seats,
      'status': status,
    };
  }
}
