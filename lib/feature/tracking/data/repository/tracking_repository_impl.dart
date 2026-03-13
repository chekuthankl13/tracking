import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tracking/core/error/failures.dart';
import 'package:tracking/feature/tracking/data/data_source/tracking_db_helper.dart';
import 'package:tracking/feature/tracking/data/data_source/tracking_remote_data_source.dart';
import 'package:tracking/feature/tracking/data/model/location_point_entity_model.dart';
import 'package:tracking/feature/tracking/data/model/tracking_session_entity_model.dart';
import 'package:tracking/feature/tracking/domain/entity/location_point_entity.dart';
import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';
import 'package:tracking/feature/tracking/domain/repository/tracking_repository.dart';

class TrackingRepositoryImpl extends TrackingRepository {
  final TrackingDbHelper dbHelper;
  final TrackingRemoteDataSource remote;

  TrackingRepositoryImpl({required this.dbHelper, required this.remote});

  @override
  Future<Either<Failure, TrackingSessionEntity>> activeSession() async {
    try {
      final db = await dbHelper.database;
      final rows = await db.query(
        'sessions',
        where: 'end_time IS NULL',
        orderBy: 'start_time DESC',
        limit: 1,
      );
      if (rows.isEmpty) {
        return left(const DatabaseFailure('No active session found'));
      }
      return right(TrackingSessionEntityModel.fromDb(rows.first));
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> addLocation({
    required LocationPointEntity point,
  }) async {
    try {
      final db = await dbHelper.database;
      await db.insert(
        'locations',
        LocationPointEntityModel.fromEntity(point).toDb(),
      );
      return right(unit);
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TrackingSessionEntity>>> allSession() async {
    try {
      final db = await dbHelper.database;
      final rows = await db.query('sessions', orderBy: 'start_time DESC');
      final data = rows.map(TrackingSessionEntityModel.fromDb).toList();
      return right(data);
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TrackingSessionEntity>> endSession() async {
    try {
      final currentEither = await activeSession();
      Failure? failure;
      TrackingSessionEntity? session;
      currentEither.fold((l) => failure = l, (r) => session = r);
      if (failure != null) return left(failure!);
      final db = await dbHelper.database;
      final endTime = DateTime.now();
      await db.update(
        'sessions',
        {'end_time': endTime.toIso8601String()},
        where: 'id = ?',
        whereArgs: [session!.id],
      );
      return right(
        TrackingSessionEntityModel.fromEntity(session!).copyWithEndTime(endTime),
      );
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LocationPointEntity>>> getSessions({
    required String id,
  }) async {
    try {
      final db = await dbHelper.database;
      final rows = await db.query(
        'locations',
        where: 'session_id = ?',
        whereArgs: [id],
        orderBy: 'timestamp ASC',
      );
      final data = rows.map(LocationPointEntityModel.fromDb).toList();
      return right(data);
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TrackingSessionEntity>> startSession() async {
    try {
      final db = await dbHelper.database;
      final now = DateTime.now();
      final session = TrackingSessionEntityModel(
        id: null,
        sessionId: now.millisecondsSinceEpoch.toString(),
        startTime: now,
        endTime: null,
        synced: false,
      );
      final id = await db.insert('sessions', session.toDb());
      return right(
        TrackingSessionEntityModel(
          id: id,
          sessionId: session.sessionId,
          startTime: session.startTime,
          endTime: session.endTime,
          synced: false,
        ),
      );
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> sync() async {
    try {
      final db = await dbHelper.database;

      final unsyncedSessions = await db.query('sessions', where: 'synced = 0');

      for (final row in unsyncedSessions) {
        final session = TrackingSessionEntityModel.fromDb(row);

        final pointsEither = await getSessions(id: session.sessionId);
        if (pointsEither.isLeft()) {
          continue;
        }
        final points = pointsEither.getOrElse(() => []);

        await remote.uploadSession(
          session: session,
          points: points.map(LocationPointEntityModel.fromEntity).toList(),
        );

        await db.update(
          'sessions',
          {'synced': 1},
          where: 'id = ?',
          whereArgs: [session.id],
        );
        await db.update(
          'locations',
          {'synced': 1},
          where: 'session_id = ?',
          whereArgs: [session.sessionId],
        );
      }
      return right(unit);
    } on DatabaseException catch (e) {
      return left(DatabaseFailure(e.toString()));
    } catch (e) {
      return left(UnknownFailure(e.toString()));
    }
  }
}