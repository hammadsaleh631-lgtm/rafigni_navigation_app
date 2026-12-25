import 'package:rafigni_navigation_app/domain/entities/driver_location_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';

abstract class LocationRepository {
  /// Updates the current driver's location in Supabase
  Future<Either<Failure, Unit>> updateDriverLocation({
    required String driverId,
    required double latitude,
    required double longitude,
  });

  /// Observes all active driver locations in real-time
  Stream<List<DriverLocationEntity>> observeDriverLocations();
}
