import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';

abstract class RideRepository {
  Future<Either<Failure, List<RideEntity>>> getRides();
  Future<Either<Failure, List<RideEntity>>> searchRides({
    required String origin,
    required String destination,
  });
  Future<Either<Failure, void>> bookRide({
    required String rideId,
    required int seats,
  });
  Future<Either<Failure, List<RideEntity>>> getMyRides();
  Future<Either<Failure, void>> createRide(RideEntity ride);
  Future<Either<Failure, void>> updateRideProgress({
    required String rideId,
    required int checkpointIndex,
  });
}
