import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';

class TrackingSessionEntityModel extends TrackingSessionEntity {
  const TrackingSessionEntityModel({
    required super.id,
    required super.sessionId,
    required super.startTime,
    required super.endTime,
    required super.synced,
  });

  factory TrackingSessionEntityModel.fromDb(Map<String, Object?> json) {
    return TrackingSessionEntityModel(
      id: json['id'] as int,
      sessionId: json['session_id'] as String,
      startTime: DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] != null
          ? DateTime.parse(json['end_time'] as String)
          : null,
      synced: (json['synced'] as int) == 1,
    );
  }

  factory TrackingSessionEntityModel.fromEntity(TrackingSessionEntity data) =>
      TrackingSessionEntityModel(
        id: data.id,
        sessionId: data.sessionId,
        startTime: data.startTime,
        endTime: data.endTime,
        synced: data.synced,
      );

  Map<String, Object?> toDb() => {
    if (id != null) 'id': id,
    'session_id': sessionId,
    'start_time': startTime.toIso8601String(),
    'end_time': endTime?.toIso8601String(),
    'synced': synced ? 1 : 0,
  };

  TrackingSessionEntity toEntity() => TrackingSessionEntity(
    id: id,
    sessionId: sessionId,
    startTime: startTime,
    endTime: endTime,
    synced: synced,
  );

  TrackingSessionEntityModel copyWithEndTime(DateTime end) =>
      TrackingSessionEntityModel(
        id: id,
        sessionId: sessionId,
        startTime: startTime,
        endTime: end,
        synced: synced,
      );
}
