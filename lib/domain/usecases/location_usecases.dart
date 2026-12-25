import 'package:rafigni_navigation_app/domain/entities/driver_location_entity.dart';
import 'package:rafigni_navigation_app/domain/repositories/location_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';

class UpdateDriverLocationUseCase {
  final LocationRepository repository;

  UpdateDriverLocationUseCase(this.repository);

  Future<Either<Failure, Unit>> call({
    required String driverId,
    required double latitude,
    required double longitude,
  }) {
    return repository.updateDriverLocation(
      driverId: driverId,
      latitude: latitude,
      longitude: longitude,
    );
  }
}

class ObserveDriverLocationsUseCase {
  final LocationRepository repository;

  ObserveDriverLocationsUseCase(this.repository);

  Stream<List<DriverLocationEntity>> call() {
    return repository.observeDriverLocations();
  }
}
