import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rafigni_navigation_app/data/datasources/auth_remote_data_source.dart';
import 'package:rafigni_navigation_app/domain/repositories/auth_repository.dart';
import 'package:rafigni_navigation_app/data/repositories/auth_repository_impl.dart';
import 'package:rafigni_navigation_app/domain/usecases/auth_usecases.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_bloc.dart';
import 'package:rafigni_navigation_app/data/datasources/ride_remote_data_source.dart';
import 'package:rafigni_navigation_app/domain/repositories/ride_repository.dart';
import 'package:rafigni_navigation_app/data/repositories/ride_repository_impl.dart';
import 'package:rafigni_navigation_app/domain/usecases/ride_usecases.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_bloc.dart';
import 'package:rafigni_navigation_app/data/datasources/chat_remote_data_source.dart';
import 'package:rafigni_navigation_app/domain/repositories/chat_repository.dart';
import 'package:rafigni_navigation_app/data/repositories/chat_repository_impl.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_bloc.dart';
import 'package:rafigni_navigation_app/data/datasources/location_remote_data_source.dart';
import 'package:rafigni_navigation_app/domain/repositories/location_repository.dart';
import 'package:rafigni_navigation_app/data/repositories/location_repository_impl.dart';
import 'package:rafigni_navigation_app/domain/usecases/location_usecases.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_bloc.dart';
import 'package:rafigni_navigation_app/core/services/logger_service.dart';
import 'package:rafigni_navigation_app/core/services/location_service.dart';

final sl = GetIt.instance; // sl stands for Service Locator

Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  //! Core
  sl.registerLazySingleton<LoggerService>(() => LoggerService());
  sl.registerLazySingleton<LocationService>(() => LocationService());

  //! Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(supabaseClient: sl()),
  );
  sl.registerLazySingleton<RideRemoteDataSource>(
    () => RideRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<LocationRemoteDataSource>(
    () => LocationRemoteDataSourceImpl(sl()),
  );

  //! Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<RideRepository>(
    () => RideRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(sl()),
  );

  //! Use cases
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));

  sl.registerLazySingleton(() => GetRidesUseCase(sl()));
  sl.registerLazySingleton(() => SearchRidesUseCase(sl()));
  sl.registerLazySingleton(() => BookRideUseCase(sl()));
  sl.registerLazySingleton(() => GetMyRidesUseCase(sl()));
  sl.registerLazySingleton(() => CreateRideUseCase(sl()));

  sl.registerLazySingleton(() => UpdateDriverLocationUseCase(sl()));
  sl.registerLazySingleton(() => ObserveDriverLocationsUseCase(sl()));

  //! Blocs
  sl.registerFactory(
    () => AuthBloc(
      signIn: sl(),
      signUp: sl(),
      signOut: sl(),
      getCurrentUser: sl(),
      resetPassword: sl(),
    ),
  );

  sl.registerFactory(
    () => RideBloc(
      getRidesUseCase: sl(),
      searchRidesUseCase: sl(),
      bookRideUseCase: sl(),
      getMyRidesUseCase: sl(),
      createRideUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => ChatBloc(
      repository: sl(),
      logger: sl(),
      getCurrentUser: sl(),
    ),
  );

  sl.registerFactory(
    () => MapBloc(
      observeDriverLocations: sl(),
      updateDriverLocation: sl(),
      locationService: sl(),
      getCurrentUser: sl(),
    ),
  );

  sl.registerFactory(() => RoleBloc());
}
