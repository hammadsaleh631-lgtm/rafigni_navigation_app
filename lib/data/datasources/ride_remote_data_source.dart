import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rafigni_navigation_app/data/models/ride_model.dart';

abstract class RideRemoteDataSource {
  Future<List<RideModel>> getRides();
  Future<List<RideModel>> searchRides(String origin, String destination);
  Future<void> bookRide(String rideId, int seats);
  Future<List<RideModel>> getMyRides();
  Future<void> createRide(RideModel ride);
  Future<void> updateRideProgress(String rideId, int checkpointIndex);
}

class RideRemoteDataSourceImpl implements RideRemoteDataSource {
  final SupabaseClient client;

  RideRemoteDataSourceImpl(this.client);

  @override
  Future<List<RideModel>> getRides() async {
    final response = await client
        .from('rides')
        .select('*, profiles:driver_id(name, avatar_url)')
        .inFilter('status', ['scheduled', 'in_progress'])
        .order('departure_time', ascending: true);
    
    return (response as List).map((json) => RideModel.fromJson(json)).toList();
  }

  @override
  Future<List<RideModel>> searchRides(String origin, String destination) async {
    final response = await client
        .from('rides')
        .select('*, profiles:driver_id(name, avatar_url)')
        .ilike('origin', '%$origin%')
        .ilike('destination', '%$destination%')
        .inFilter('status', ['scheduled', 'in_progress']);
    
    return (response as List).map((json) => RideModel.fromJson(json)).toList();
  }

  @override
  Future<void> bookRide(String rideId, int seats) async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    await client.rpc('book_ride_atomic', params: {
      'p_ride_id': rideId,
      'p_seats': seats,
    });
  }

  @override
  Future<List<RideModel>> getMyRides() async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    // Fetch rides where user is driver OR where user has a ride_request
    final driverRides = await client
        .from('rides')
        .select('*, profiles:driver_id(name, avatar_url)')
        .eq('driver_id', userId);

    final passengerRequests = await client
        .from('ride_requests')
        .select('ride_id')
        .eq('passenger_id', userId);

    final rideIdsAsPassenger = (passengerRequests as List).map((r) => r['ride_id']).toList();

    if (rideIdsAsPassenger.isEmpty) {
      return (driverRides as List).map((json) => RideModel.fromJson(json)).toList();
    }

    final passengerRides = await client
        .from('rides')
        .select('*, profiles:driver_id(name, avatar_url)')
        .inFilter('id', rideIdsAsPassenger);

    final allRides = [...(driverRides as List), ...(passengerRides as List)];
    // Deduplicate and map
    final uniqueRides = {for (var r in allRides) r['id']: r}.values.toList();
    
    return uniqueRides.map((json) => RideModel.fromJson(json)).toList();
  }

  @override
  Future<void> createRide(RideModel ride) async {
    final response = await client.from('rides').insert(ride.toJson());
    if (response != null) {
      // In newer Supabase packages, insert returns null on success if no select is used.
    }
  }
  @override
  Future<void> updateRideProgress(String rideId, int checkpointIndex) async {
    await client
        .from('rides')
        .update({'current_checkpoint_index': checkpointIndex})
        .eq('id', rideId);
  }
}
