import 'package:dartz/dartz.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/feature/tracking/domain/entity/location_point_entity.dart';
import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';

abstract class TrackingRepository {
 Future<Either<Failure,TrackingSessionEntity>> startSession(); 
 Future<Either<Failure,TrackingSessionEntity>> endSession(); 
 Future<Either<Failure,TrackingSessionEntity>> activeSession(); 



 Future<Either<Failure,Unit>> addLocation({required LocationPointEntity point}); 
 Future<Either<Failure,List<TrackingSessionEntity>>> allSession(); 
 Future<Either<Failure,List<LocationPointEntity>>> getSessions({required String id}); 
 
 Future<Either<Failure,Unit>> sync(); 
  
}