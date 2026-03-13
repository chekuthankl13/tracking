import 'package:dartz/dartz.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/core/usecase/usecase.dart';
import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';

class AllSessionsUsecase extends UseCase<List<TrackingSessionEntity>, NoParams> {
  final TrackingRepository repository;
  AllSessionsUsecase({required this.repository});

  @override
  Future<Either<Failure, List<TrackingSessionEntity>>> call(NoParams params) {
    return repository.allSession();
  }
}
