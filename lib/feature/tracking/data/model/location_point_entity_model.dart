import 'package:tracking/feature/tracking/domain/entity/location_point_entity.dart';

class LocationPointEntityModel extends LocationPointEntity {
  const LocationPointEntityModel({
    required super.id,
    required super.sessionId,
    required super.timestamp,
    required super.latitude,
    required super.longitude,
    required super.accuracy,
    required super.altitude,
    required super.speed,
    required super.heading,
    required super.speedAccuracy,
    required super.altitudeAccuracy,
    required super.headingAccuracy,
    required super.floor,
    required super.isMocked,
    required super.provider,
    required super.rawJson,
    required super.synced,
  });

  factory LocationPointEntityModel.fromDb(Map<String, Object?> json) =>
      LocationPointEntityModel(
        id: json['id'] as int,
        sessionId: json['session_id'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        accuracy: (json['accuracy'] as num?)?.toDouble(),
        altitude: (json['altitude'] as num?)?.toDouble(),
        speed: (json['speed'] as num?)?.toDouble(),
        heading: (json['heading'] as num?)?.toDouble(),
        speedAccuracy: (json['speed_accuracy'] as num?)?.toDouble(),
        altitudeAccuracy: (json['altitude_accuracy'] as num?)?.toDouble(),
        headingAccuracy: (json['heading_accuracy'] as num?)?.toDouble(),
        floor: json['floor'] as int?,
        isMocked: (json['is_mocked'] as int?) == 1,
        provider: json['provider'] as String?,
        rawJson: json['raw_json'] as String?,
        synced: (json['synced'] as int?) == 1,
      );

  factory LocationPointEntityModel.fromEntity(LocationPointEntity data) =>
      LocationPointEntityModel(
        id: data.id,
        sessionId: data.sessionId,
        timestamp: data.timestamp,
        latitude: data.latitude,
        longitude: data.longitude,
        accuracy: data.accuracy,
        altitude: data.altitude,
        speed: data.speed,
        heading: data.heading,
        speedAccuracy: data.speedAccuracy,
        altitudeAccuracy: data.altitudeAccuracy,
        headingAccuracy: data.headingAccuracy,
        floor: data.floor,
        isMocked: data.isMocked,
        provider: data.provider,
        rawJson: data.rawJson,
        synced: data.synced,
      );

  Map<String, Object?> toDb() => {
    if (id != null) 'id': id,
    'session_id': sessionId,
    'timestamp': timestamp.toIso8601String(),
    'latitude': latitude,
    'longitude': longitude,
    'accuracy': accuracy,
    'altitude': altitude,
    'speed': speed,
    'heading': heading,
    'speed_accuracy': speedAccuracy,
    'altitude_accuracy': altitudeAccuracy,
    'heading_accuracy': headingAccuracy,
    'floor': floor,
    'is_mocked': isMocked == true ? 1 : 0,
    'provider': provider,
    'raw_json': rawJson,
    'synced': synced ? 1 : 0,
  };
}
