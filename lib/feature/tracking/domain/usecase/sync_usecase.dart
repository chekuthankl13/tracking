import 'package:dartz/dartz.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/core/usecase/usecase.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';

class SyncUsecase extends UseCase<Unit, NoParams> {
  final TrackingRepository repository;
  SyncUsecase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repository.sync();
  }
}
