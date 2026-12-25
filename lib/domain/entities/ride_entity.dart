import 'package:equatable/equatable.dart';

class RideEntity extends Equatable {
  final String id;
  final String driverId;
  final String origin;
  final String destination;
  final DateTime departureTime;
  final double price;
  final int availableSeats;
  final String? driverName;
  final String? driverAvatarUrl;
  final String? rideType;
  final String? status;
  final List<Map<String, dynamic>> checkpoints;
  final int currentCheckpointIndex;

  const RideEntity({
    required this.id,
    required this.driverId,
    required this.origin,
    required this.destination,
    required this.departureTime,
    required this.price,
    required this.availableSeats,
    this.driverName,
    this.driverAvatarUrl,
    this.rideType,
    this.status,
    this.checkpoints = const [],
    this.currentCheckpointIndex = -1,
  });

  @override
  List<Object?> get props => [
        id,
        driverId,
        origin,
        destination,
        departureTime,
        price,
        availableSeats,
        driverName,
        driverAvatarUrl,
        rideType,
        status,
        checkpoints,
        currentCheckpointIndex,
      ];
}

class RideRequestEntity extends Equatable {
  final String id;
  final String rideId;
  final String passengerId;
  final int seats;
  final String status;

  const RideRequestEntity({
    required this.id,
    required this.rideId,
    required this.passengerId,
    required this.seats,
    required this.status,
  });

  @override
  List<Object?> get props => [id, rideId, passengerId, seats, status];
}
