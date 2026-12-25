import 'package:rafigni_navigation_app/domain/entities/driver_location_entity.dart';
import 'package:rafigni_navigation_app/domain/repositories/location_repository.dart';
import 'package:rafigni_navigation_app/data/datasources/location_remote_data_source.dart';
import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';
import 'package:rafigni_navigation_app/core/error/exceptions.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDataSource remoteDataSource;

  LocationRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Unit>> updateDriverLocation({
    required String driverId,
    required double latitude,
    required double longitude,
  }) async {
    try {
      await remoteDataSource.updateDriverLocation(
        driverId: driverId,
        latitude: latitude,
        longitude: longitude,
      );
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<List<DriverLocationEntity>> observeDriverLocations() {
    return remoteDataSource.observeDriverLocations();
  }
}
