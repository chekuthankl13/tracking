import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tracking/core/usecase/usecase.dart';
import 'package:tracking/feature/tracking/domain/entity/location_point_entity.dart';
import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';
import 'package:tracking/feature/tracking/domain/usecase/add_location_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/all_sessions_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/current_session_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/end_session_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/get_session_locations_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/start_session_usecase.dart';
import 'package:tracking/feature/tracking/domain/usecase/sync_usecase.dart';

part 'tracking_cubit.freezed.dart';
part 'tracking_state.dart';

class TrackingCubit extends Cubit<TrackingState> {
  final StartSessionUsecase startSessionUsecase;
  final EndSessionUsecase endSessionUsecase;
  final CurrentSessionUsecase currentSessionUsecase;
  final AddLocationUsecase addLocationUsecase;
  final AllSessionsUsecase allSessionsUsecase;
  final GetSessionLocationsUsecase getSessionLocationsUsecase;
  final SyncUsecase syncUsecase;
  final Connectivity connectivity;

  StreamSubscription<Position>? _positionSub;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  TrackingCubit({
    required this.startSessionUsecase,
    required this.endSessionUsecase,
    required this.currentSessionUsecase,
    required this.addLocationUsecase,
    required this.allSessionsUsecase,
    required this.getSessionLocationsUsecase,
    required this.syncUsecase,
    required this.connectivity,
  }) : super(const TrackingState());

  Future<void> init() async {
    await _restoreCurrentSession();
    await loadSessions();
    _listenConnectivity();
  }

  Future<void> _restoreCurrentSession() async {
    final result = await currentSessionUsecase(NoParams());
    await result.fold(
      (_) async => emit(state.copyWith(activeSession: null, tracking: false)),
      (session) async {
        emit(state.copyWith(activeSession: session, tracking: true));
        await _startLocationStream(session.sessionId);
        await selectSession(session.sessionId);
      },
    );
  }

  Future<void> loadSessions() async {
    emit(state.copyWith(loading: true, error: null));
    final result = await allSessionsUsecase(NoParams());
    await result.fold(
      (failure) async =>
          emit(state.copyWith(loading: false, error: failure.message)),
      (sessions) async {
        emit(state.copyWith(loading: false, sessions: sessions));
        if (state.selectedSessionId == null && sessions.isNotEmpty) {
          await selectSession(sessions.first.sessionId);
        }
      },
    );
  }

  Future<void> startTracking() async {
    if (state.tracking) return;
    emit(state.copyWith(loading: true, error: null, message: null));

    final hasPermission = await _requestPermission();
    if (!hasPermission) {
      emit(
        state.copyWith(
          loading: false,
          error: 'Location permission denied or service disabled',
        ),
      );
      return;
    }

    final result = await startSessionUsecase(NoParams());
    await result.fold(
      (failure) async => emit(
        state.copyWith(loading: false, error: failure.message),
      ),
      (session) async {
        emit(
          state.copyWith(
            loading: false,
            tracking: true,
            activeSession: session,
            message: 'Tracking started',
          ),
        );
        await _startLocationStream(session.sessionId);
        await selectSession(session.sessionId);
        await loadSessions();
      },
    );
  }

  Future<void> stopTracking() async {
    if (!state.tracking) return;
    emit(state.copyWith(loading: true, error: null, message: null));
    final stoppedSessionId = state.activeSession?.sessionId;
    await _cancelPositionSub();

    final result = await endSessionUsecase(NoParams());
    await result.fold(
      (failure) async => emit(
        state.copyWith(loading: false, error: failure.message),
      ),
      (_) async {
        emit(
          state.copyWith(
            loading: false,
            tracking: false,
            activeSession: null,
            message: 'Tracking stopped',
          ),
        );
        if (stoppedSessionId != null) {
          await selectSession(stoppedSessionId);
        }
        await loadSessions();
        await syncNow();
      },
    );
  }

  Future<void> selectSession(String sessionId) async {
    emit(
      state.copyWith(
        selectedSessionId: sessionId,
        loading: true,
        error: null,
        selectedPoints: [],
      ),
    );
    final result = await getSessionLocationsUsecase(
      GetSessionLocationsParams(sessionId: sessionId),
    );
    result.fold(
      (failure) => emit(state.copyWith(loading: false, error: failure.message)),
      (points) => emit(state.copyWith(loading: false, selectedPoints: points)),
    );
  }

  Future<void> syncNow() async {
    emit(state.copyWith(syncing: true, error: null));
    final result = await syncUsecase(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(syncing: false, error: failure.message)),
      (_) => emit(state.copyWith(syncing: false, message: 'Synced')),
    );
    await loadSessions();
  }

  Future<void> _startLocationStream(String sessionId) async {
    await _cancelPositionSub();
    final settings = Platform.isAndroid
        ? AndroidSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 0,
            intervalDuration: const Duration(seconds: 10),
            foregroundNotificationConfig: const ForegroundNotificationConfig(
              notificationTitle: 'Tracking active',
              notificationText: 'Location tracking is running in background',
              enableWakeLock: true,
            ),
          )
        : AppleSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 0,
            pauseLocationUpdatesAutomatically: false,
            showBackgroundLocationIndicator: true,
          );
    _positionSub = Geolocator.getPositionStream(
      locationSettings: settings,
    ).listen((position) async {
      final point = LocationPointEntity(
        id: null,
        sessionId: sessionId,
        timestamp: position.timestamp,
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        altitude: position.altitude,
        speed: position.speed,
        heading: position.heading,
        speedAccuracy: position.speedAccuracy,
        altitudeAccuracy: position.altitudeAccuracy,
        headingAccuracy: position.headingAccuracy,
        floor: position.floor?.toInt(),
        isMocked: position.isMocked,
        provider: 'geolocator',
        rawJson: jsonEncode(position.toJson()),
        synced: false,
      );
      await addLocationUsecase(AddLocationParams(point: point));
      if (state.selectedSessionId == sessionId) {
        await selectSession(sessionId);
      }
    });
  }

  Future<void> _cancelPositionSub() async {
    final sub = _positionSub;
    _positionSub = null;
    if (sub == null) return;
    try {
      await sub.cancel();
    } on PlatformException catch (e) {
      final msg = e.message ?? '';
      if (!msg.contains('No active stream to cancel')) {
        rethrow;
      }
    }
  }

  void _listenConnectivity() {
    _connectivitySub?.cancel();
    _connectivitySub = connectivity.onConnectivityChanged.listen((results) async {
      final online =
          results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.ethernet);
      if (online) {
        await syncNow();
      }
    });
  }

  Future<bool> _requestPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  @override
  Future<void> close() async {
    await _cancelPositionSub();
    await _connectivitySub?.cancel();
    return super.close();
  }
}
