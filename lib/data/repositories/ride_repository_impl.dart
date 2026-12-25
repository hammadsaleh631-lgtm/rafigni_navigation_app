import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';
import 'package:rafigni_navigation_app/data/datasources/ride_remote_data_source.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';
import 'package:rafigni_navigation_app/domain/repositories/ride_repository.dart';
import 'package:rafigni_navigation_app/data/models/ride_model.dart';

class RideRepositoryImpl implements RideRepository {
  final RideRemoteDataSource remoteDataSource;

  RideRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<RideEntity>>> getRides() async {
    try {
      final rides = await remoteDataSource.getRides();
      return Right(rides);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RideEntity>>> searchRides({
    required String origin,
    required String destination,
  }) async {
    try {
      final rides = await remoteDataSource.searchRides(origin, destination);
      return Right(rides);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> bookRide({
    required String rideId,
    required int seats,
  }) async {
    try {
      await remoteDataSource.bookRide(rideId, seats);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RideEntity>>> getMyRides() async {
    try {
      final rides = await remoteDataSource.getMyRides();
      return Right(rides);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createRide(RideEntity ride) async {
    try {
      await remoteDataSource.createRide(RideModel(
        id: ride.id,
        driverId: ride.driverId,
        origin: ride.origin,
        destination: ride.destination,
        departureTime: ride.departureTime,
        price: ride.price,
        availableSeats: ride.availableSeats,
        rideType: ride.rideType ?? 'shared',
        status: ride.status ?? 'scheduled',
        driverName: ride.driverName,
        driverAvatarUrl: ride.driverAvatarUrl,
        checkpoints: ride.checkpoints,
        currentCheckpointIndex: ride.currentCheckpointIndex,
      ));
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateRideProgress({
    required String rideId,
    required int checkpointIndex,
  }) async {
    try {
      await remoteDataSource.updateRideProgress(rideId, checkpointIndex);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
