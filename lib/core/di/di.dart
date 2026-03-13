import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:tracking/feature/tracking/data/data_source/tracking_db_helper.dart';
import 'package:tracking/feature/tracking/data/data_source/tracking_remote_data_source.dart';
import 'package:tracking/feature/tracking/data/repository/tracking_repository_impl.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';
import 'package:tracking/feature/tracking/domain/usecase/add_location_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/all_sessions_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/current_session_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/end_session_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/get_session_locations_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/start_session_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/sync_usecase.dart';
import 'package:tracking/feature/tracking/presentation/cubit/tracking_cubit.dart';


var sl = GetIt.instance;
Future<void> initDependency() async {


   sl.registerLazySingleton(() => FirebaseFirestore.instance);
   sl.registerLazySingleton(() => TrackingDbHelper.instance);
   sl.registerLazySingleton(() => Connectivity());



  sl.registerFactory(() => TrackingCubit(addLocationUsecase: sl(),allSessionsUsecase: sl(),connectivity: sl(),currentSessionUsecase: sl(),endSessionUsecase: sl(),getSessionLocationsUsecase: sl(),startSessionUsecase: sl(),syncUsecase: sl()));

    
  sl.registerLazySingleton(() => AddLocationUsecase(repository: sl()));
  sl.registerLazySingleton(() => AllSessionsUsecase(repository: sl()));
  sl.registerLazySingleton(() => CurrentSessionUsecase(repository: sl()));
  sl.registerLazySingleton(() => EndSessionUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetSessionLocationsUsecase(repository: sl()));
  sl.registerLazySingleton(() => StartSessionUsecase(repository: sl()));
  sl.registerLazySingleton(() => SyncUsecase(repository: sl()));


sl.registerLazySingleton<TrackingRepository>(
    () => TrackingRepositoryImpl(remote: sl(),dbHelper: sl()),
  );

  sl.registerLazySingleton<TrackingRemoteDataSource>(
    () => TrackingRemoteDataSourceImpl(firestore: sl()),
  );

}
