import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafigni_navigation_app/core/usecases/usecase.dart';
import 'package:rafigni_navigation_app/domain/usecases/ride_usecases.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_event.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_state.dart';

class RideBloc extends Bloc<RideEvent, RideState> {
  final GetRidesUseCase getRidesUseCase;
  final SearchRidesUseCase searchRidesUseCase;
  final BookRideUseCase bookRideUseCase;
  final GetMyRidesUseCase getMyRidesUseCase;
  final CreateRideUseCase createRideUseCase;

  RideBloc({
    required this.getRidesUseCase,
    required this.searchRidesUseCase,
    required this.bookRideUseCase,
    required this.getMyRidesUseCase,
    required this.createRideUseCase,
  }) : super(const RideState()) {
    on<RideFetchRequested>(_onFetchRequested);
    on<RideSearchRequested>(_onSearchRequested);
    on<RideBookRequested>(_onBookRequested);
    on<RideMyRidesRequested>(_onMyRidesRequested);
    on<RideCreateRequested>(_onCreateRequested);
  }

  Future<void> _onFetchRequested(
    RideFetchRequested event,
    Emitter<RideState> emit,
  ) async {
    emit(state.copyWith(trendingStatus: RideBlocStatus.loading));
    final result = await getRidesUseCase(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        trendingStatus: RideBlocStatus.error,
        errorMessage: failure.message,
      )),
      (rides) => emit(state.copyWith(
        trendingStatus: RideBlocStatus.success,
        trendingRides: rides,
      )),
    );
  }

  Future<void> _onSearchRequested(
    RideSearchRequested event,
    Emitter<RideState> emit,
  ) async {
    emit(state.copyWith(searchStatus: RideBlocStatus.loading));
    final result = await searchRidesUseCase(
      SearchRidesParams(origin: event.origin, destination: event.destination),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        searchStatus: RideBlocStatus.error,
        errorMessage: failure.message,
      )),
      (rides) => emit(state.copyWith(
        searchStatus: RideBlocStatus.success,
        searchResults: rides,
      )),
    );
  }

  Future<void> _onBookRequested(
    RideBookRequested event,
    Emitter<RideState> emit,
  ) async {
    emit(state.copyWith(myRidesStatus: RideBlocStatus.loading));
    final result = await bookRideUseCase(
      BookRideParams(rideId: event.rideId, seats: event.seats),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        myRidesStatus: RideBlocStatus.error,
        errorMessage: failure.message,
      )),
      (_) => emit(state.copyWith(
        myRidesStatus: RideBlocStatus.success,
        successMessage: 'Booking request sent!',
      )),
    );
  }

  Future<void> _onMyRidesRequested(
    RideMyRidesRequested event,
    Emitter<RideState> emit,
  ) async {
    emit(state.copyWith(myRidesStatus: RideBlocStatus.loading));
    final result = await getMyRidesUseCase(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        myRidesStatus: RideBlocStatus.error,
        errorMessage: failure.message,
      )),
      (rides) => emit(state.copyWith(
        myRidesStatus: RideBlocStatus.success,
        myRides: rides,
      )),
    );
  }

  Future<void> _onCreateRequested(
    RideCreateRequested event,
    Emitter<RideState> emit,
  ) async {
    emit(state.copyWith(myRidesStatus: RideBlocStatus.loading));
    final result = await createRideUseCase(event.ride);
    result.fold(
      (failure) => emit(state.copyWith(
        myRidesStatus: RideBlocStatus.error,
        errorMessage: failure.message,
      )),
      (_) => emit(state.copyWith(
        myRidesStatus: RideBlocStatus.success,
        successMessage: 'Ride created successfully!',
      )),
    );
  }
}
