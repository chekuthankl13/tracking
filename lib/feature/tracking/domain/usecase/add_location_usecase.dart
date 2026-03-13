import 'package:dartz/dartz.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/core/usecase/usecase.dart';
import 'package:tracking/feature/tracking/domain/entity/location_point_entity.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';

class AddLocationParams {
  final LocationPointEntity point;
  const AddLocationParams({required this.point});
}

class AddLocationUsecase extends UseCase<Unit, AddLocationParams> {
  final TrackingRepository repository;
  AddLocationUsecase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(AddLocationParams params) {
    return repository.addLocation(point: params.point);
  }
}
