import 'package:dartz/dartz.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/core/usecase/usecase.dart';
import 'package:tracking/feature/tracking/domain/entity/location_point_entity.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';

class GetSessionLocationsParams {
  final String sessionId;
  const GetSessionLocationsParams({required this.sessionId});
}

class GetSessionLocationsUsecase
    extends UseCase<List<LocationPointEntity>, GetSessionLocationsParams> {
  final TrackingRepository repository;
  GetSessionLocationsUsecase({required this.repository});

  @override
  Future<Either<Failure, List<LocationPointEntity>>> call(
    GetSessionLocationsParams params,
  ) {
    return repository.getSessions(id: params.sessionId);
  }
}
