import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tracking/feature/tracking/data/model/location_point_entity_model.dart';
import 'package:tracking/feature/tracking/data/model/tracking_session_entity_model.dart';


abstract interface class TrackingRemoteDataSource {
  Future<void> uploadSession({
    required TrackingSessionEntityModel session,
    required List<LocationPointEntityModel> points,
  });
}

class TrackingRemoteDataSourceImpl extends TrackingRemoteDataSource {
  final FirebaseFirestore firestore;

  TrackingRemoteDataSourceImpl({required this.firestore});

  @override
  Future<void> uploadSession({
    required TrackingSessionEntityModel session,
    required List<LocationPointEntityModel> points,
  }) async {
    final sessionRef = firestore.collection('sessions').doc(session.sessionId);

    await sessionRef.set({
      'sessionId': session.sessionId,
      'startTime': session.startTime.toIso8601String(),
      'endTime': session.endTime?.toIso8601String(),
      'syncedAt': DateTime.now().toIso8601String(),
    }, SetOptions(merge: true));

    final batch = firestore.batch();
    for (final p in points) {
      final docRef = sessionRef.collection('locations').doc();
      batch.set(docRef, {
        'timestamp': p.timestamp.toIso8601String(),
        'latitude': p.latitude,
        'longitude': p.longitude,
        'accuracy': p.accuracy,
        'altitude': p.altitude,
        'speed': p.speed,
        'heading': p.heading,
        'speedAccuracy': p.speedAccuracy,
        'altitudeAccuracy': p.altitudeAccuracy,
        'headingAccuracy': p.headingAccuracy,
        'floor': p.floor,
        'isMocked': p.isMocked,
        'provider': p.provider,
        'rawJson': p.rawJson,
      });
    }
    await batch.commit();
  }
}