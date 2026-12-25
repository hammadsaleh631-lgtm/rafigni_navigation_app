import 'package:fpdart/fpdart.dart';
import 'package:rafigni_navigation_app/core/error/failure.dart';
import 'package:rafigni_navigation_app/core/usecases/usecase.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';
import 'package:rafigni_navigation_app/domain/repositories/ride_repository.dart';

class GetRidesUseCase implements UseCase<List<RideEntity>, NoParams> {
  final RideRepository repository;
  GetRidesUseCase(this.repository);

  @override
  Future<Either<Failure, List<RideEntity>>> call(NoParams params) {
    return repository.getRides();
  }
}

class SearchRidesUseCase implements UseCase<List<RideEntity>, SearchRidesParams> {
  final RideRepository repository;
  SearchRidesUseCase(this.repository);

  @override
  Future<Either<Failure, List<RideEntity>>> call(SearchRidesParams params) {
    return repository.searchRides(
      origin: params.origin,
      destination: params.destination,
    );
  }
}

class SearchRidesParams {
  final String origin;
  final String destination;
  SearchRidesParams({required this.origin, required this.destination});
}

class BookRideUseCase implements UseCase<void, BookRideParams> {
  final RideRepository repository;
  BookRideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(BookRideParams params) {
    return repository.bookRide(
      rideId: params.rideId,
      seats: params.seats,
    );
  }
}

class BookRideParams {
  final String rideId;
  final int seats;
  BookRideParams({required this.rideId, required this.seats});
}

class GetMyRidesUseCase implements UseCase<List<RideEntity>, NoParams> {
  final RideRepository repository;
  GetMyRidesUseCase(this.repository);

  @override
  Future<Either<Failure, List<RideEntity>>> call(NoParams params) {
    return repository.getMyRides();
  }
}

class CreateRideUseCase implements UseCase<void, RideEntity> {
  final RideRepository repository;
  CreateRideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RideEntity ride) {
    return repository.createRide(ride);
  }
}
