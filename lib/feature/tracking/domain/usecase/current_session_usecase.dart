import 'package:dartz/dartz.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/core/usecase/usecase.dart';
import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';

class CurrentSessionUsecase extends UseCase<TrackingSessionEntity,NoParams> {
  final TrackingRepository repository;

  CurrentSessionUsecase({required this.repository});
  @override
  Future<Either<Failure, TrackingSessionEntity>> call(NoParams params) async{
   return await repository.activeSession();
  }
  
}