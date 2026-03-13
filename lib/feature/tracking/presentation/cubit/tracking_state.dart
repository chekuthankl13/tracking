part of 'tracking_cubit.dart';

@freezed
abstract class TrackingState with _$TrackingState {
  const factory TrackingState({
    @Default(false) bool loading,
    @Default(false) bool tracking,
    @Default(false) bool syncing,
    TrackingSessionEntity? activeSession,
    @Default(<TrackingSessionEntity>[]) List<TrackingSessionEntity> sessions,
    @Default(<LocationPointEntity>[]) List<LocationPointEntity> selectedPoints,
    String? selectedSessionId,
    String? message,
    String? error,
  }) = _TrackingState;
}
