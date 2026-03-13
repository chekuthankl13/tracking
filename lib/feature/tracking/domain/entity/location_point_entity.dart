class LocationPointEntity {
  final int? id;
  final String sessionId;
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final double? accuracy;
  final double? altitude;
  final double? speed;
  final double? heading;
  final double? speedAccuracy;
  final double? altitudeAccuracy;
  final double? headingAccuracy;
  final int? floor;
  final bool? isMocked;
  final String? provider;
  final String? rawJson;
  final bool synced;

  const LocationPointEntity({
    required this.id,
    required this.sessionId,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.altitude,
    required this.speed,
    required this.heading,
    required this.speedAccuracy,
    required this.altitudeAccuracy,
    required this.headingAccuracy,
    required this.floor,
    required this.isMocked,
    required this.provider,
    required this.rawJson,
    required this.synced,
  });
}