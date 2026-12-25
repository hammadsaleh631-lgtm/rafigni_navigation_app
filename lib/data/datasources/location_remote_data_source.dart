import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rafigni_navigation_app/data/models/driver_location_model.dart';

abstract class LocationRemoteDataSource {
  Future<void> updateDriverLocation({
    required String driverId,
    required double latitude,
    required double longitude,
  });

  Stream<List<DriverLocationModel>> observeDriverLocations();
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final SupabaseClient client;

  LocationRemoteDataSourceImpl(this.client);

  @override
  Future<void> updateDriverLocation({
    required String driverId,
    required double latitude,
    required double longitude,
  }) async {
    await client.from('driver_locations').upsert({
      'driver_id': driverId,
      'latitude': latitude,
      'longitude': longitude,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  @override
  Stream<List<DriverLocationModel>> observeDriverLocations() {
    return client
        .from('driver_locations')
        .stream(primaryKey: ['driver_id'])
        .map((list) => list.map((json) => DriverLocationModel.fromJson(json)).toList());
  }
}
