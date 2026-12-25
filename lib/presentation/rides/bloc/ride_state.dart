import 'package:equatable/equatable.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';

enum RideBlocStatus { initial, loading, success, error }

class RideState extends Equatable {
  final List<RideEntity> trendingRides;
  final RideBlocStatus trendingStatus;
  
  final List<RideEntity> searchResults;
  final RideBlocStatus searchStatus;
  
  final List<RideEntity> myRides;
  final RideBlocStatus myRidesStatus;
  
  final String? errorMessage;
  final String? successMessage;

  const RideState({
    this.trendingRides = const [],
    this.trendingStatus = RideBlocStatus.initial,
    this.searchResults = const [],
    this.searchStatus = RideBlocStatus.initial,
    this.myRides = const [],
    this.myRidesStatus = RideBlocStatus.initial,
    this.errorMessage,
    this.successMessage,
  });

  RideState copyWith({
    List<RideEntity>? trendingRides,
    RideBlocStatus? trendingStatus,
    List<RideEntity>? searchResults,
    RideBlocStatus? searchStatus,
    List<RideEntity>? myRides,
    RideBlocStatus? myRidesStatus,
    String? errorMessage,
    String? successMessage,
  }) {
    return RideState(
      trendingRides: trendingRides ?? this.trendingRides,
      trendingStatus: trendingStatus ?? this.trendingStatus,
      searchResults: searchResults ?? this.searchResults,
      searchStatus: searchStatus ?? this.searchStatus,
      myRides: myRides ?? this.myRides,
      myRidesStatus: myRidesStatus ?? this.myRidesStatus,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props => [
        trendingRides,
        trendingStatus,
        searchResults,
        searchStatus,
        myRides,
        myRidesStatus,
        errorMessage,
        successMessage,
      ];
}
