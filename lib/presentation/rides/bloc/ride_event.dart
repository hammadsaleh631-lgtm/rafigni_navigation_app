import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';

abstract class RideEvent extends Equatable {
  const RideEvent();

  @override
  List<Object?> get props => [];
}

class RideFetchRequested extends RideEvent {}

class RideSearchRequested extends RideEvent {
  final String origin;
  final String destination;

  const RideSearchRequested({required this.origin, required this.destination});

  @override
  List<Object?> get props => [origin, destination];
}

class RideBookRequested extends RideEvent {
  final String rideId;
  final int seats;

  const RideBookRequested({required this.rideId, required this.seats});

  @override
  List<Object?> get props => [rideId, seats];
}

class RideMyRidesRequested extends RideEvent {}

class RideCreateRequested extends RideEvent {
  final RideEntity ride;
  const RideCreateRequested(this.ride);

  @override
  List<Object?> get props => [ride];
}

class RideUpdateProgressRequested extends RideEvent {
  final String rideId;
  final int checkpointIndex;
  const RideUpdateProgressRequested({required this.rideId, required this.checkpointIndex});

  @override
  List<Object?> get props => [rideId, checkpointIndex];
}
