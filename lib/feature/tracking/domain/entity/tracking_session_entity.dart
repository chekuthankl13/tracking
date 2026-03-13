class TrackingSessionEntity {
  final int? id;
  final String sessionId;
  final DateTime startTime;
  final DateTime? endTime;
  final bool synced;

  const TrackingSessionEntity({
    required this.id,
    required this.sessionId,
    required this.startTime,
    required this.endTime,
    required this.synced,
  });
}