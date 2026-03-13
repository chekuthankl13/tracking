import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:tracking/feature/tracking/domain/entity/tracking_session_entity.dart';
import 'package:tracking/feature/tracking/presentation/cubit/tracking_cubit.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  GoogleMapController? _mapController;
  LatLng? _currentLatLng;

  @override
  void initState() {
    super.initState();
    _loadCurrentLocation();
  }

  Future<void> _loadCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission != LocationPermission.always &&
        permission != LocationPermission.whileInUse) {
      return;
    }

    final position = await Geolocator.getCurrentPosition();
    if (!mounted) return;
    setState(() {
      _currentLatLng = LatLng(position.latitude, position.longitude);
    });
    _centerToCurrentIfNoRoute();
  }

  void _centerToCurrentIfNoRoute() {
    if (_currentLatLng == null) return;
    final selectedPoints = context.read<TrackingCubit>().state.selectedPoints;
    if (selectedPoints.isNotEmpty) return;
    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(_currentLatLng!, 16),
    );
  }

  Future<void> _fitRouteBounds(List<LatLng> points) async {
    if (_mapController == null || points.isEmpty) return;
    if (points.length == 1) {
      await _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(points.first, 16),
      );
      return;
    }

    var minLat = points.first.latitude;
    var maxLat = points.first.latitude;
    var minLng = points.first.longitude;
    var maxLng = points.first.longitude;

    for (final p in points) {
      if (p.latitude < minLat) minLat = p.latitude;
      if (p.latitude > maxLat) maxLat = p.latitude;
      if (p.longitude < minLng) minLng = p.longitude;
      if (p.longitude > maxLng) maxLng = p.longitude;
    }

    await _mapController!.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLng),
          northeast: LatLng(maxLat, maxLng),
        ),
        60,
      ),
    );
  }

  double _totalDistanceKm(List<LatLng> points) {
    if (points.length < 2) return 0;
    var meters = 0.0;
    for (var i = 1; i < points.length; i++) {
      meters += Geolocator.distanceBetween(
        points[i - 1].latitude,
        points[i - 1].longitude,
        points[i].latitude,
        points[i].longitude,
      );
    }
    return meters / 1000;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TrackingCubit, TrackingState>(
      listener: (context, state) {
        if (state.error != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error!)));
        }
        final routePoints = state.selectedPoints
            .map((e) => LatLng(e.latitude, e.longitude))
            .toList();
        if (routePoints.isNotEmpty) {
          _fitRouteBounds(routePoints);
        }
      },
      builder: (context, state) {
        final points = state.selectedPoints;
        final polylinePoints = points
            .map((e) => LatLng(e.latitude, e.longitude))
            .toList();
        TrackingSessionEntity? selectedSession;
        if (state.selectedSessionId != null) {
          for (final s in state.sessions) {
            if (s.sessionId == state.selectedSessionId) {
              selectedSession = s;
              break;
            }
          }
        }
        final startPoint = polylinePoints.isNotEmpty ? polylinePoints.first : null;
        final endPoint = polylinePoints.isNotEmpty ? polylinePoints.last : null;
        final totalDistanceKm = _totalDistanceKm(polylinePoints);
        final markers = <Marker>{};
        if (_currentLatLng != null) {
          markers.add(
            Marker(
              markerId: const MarkerId('current'),
              position: _currentLatLng!,
              infoWindow: const InfoWindow(title: 'Current Location'),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure,
              ),
            ),
          );
        }
        if (polylinePoints.isNotEmpty) {
          markers.add(
            Marker(
              markerId: const MarkerId('start'),
              position: polylinePoints.first,
              infoWindow: const InfoWindow(title: 'Start'),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueGreen,
              ),
            ),
          );
          markers.add(
            Marker(
              markerId: const MarkerId('end'),
              position: polylinePoints.last,
              infoWindow: const InfoWindow(title: 'End'),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueRed,
              ),
            ),
          );
          for (var i = 1; i < polylinePoints.length - 1; i++) {
            markers.add(
              Marker(
                markerId: MarkerId('joint_$i'),
                position: polylinePoints[i],
                icon: BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueOrange,
                ),
              ),
            );
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Tracking Dashboard'),
            actions: [
              IconButton(
                onPressed: state.syncing
                    ? null
                    : () => context.read<TrackingCubit>().syncNow(),
                icon: state.syncing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync),
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: Row(
                  children: [
                    _StatusChip(
                      icon: state.tracking ? Icons.gps_fixed : Icons.gps_off,
                      label: state.tracking ? 'Tracking ON' : 'Tracking OFF',
                      color: state.tracking ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    _StatusChip(
                      icon: state.syncing ? Icons.sync : Icons.cloud_done,
                      label: state.syncing ? 'Syncing' : 'Ready',
                      color: state.syncing ? Colors.orange : Colors.blueGrey,
                    ),
                    const Spacer(),
                    Text(
                      '${state.sessions.length} Sessions',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: Card(
                  margin: const EdgeInsets.all(12),
                  clipBehavior: Clip.antiAlias,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: polylinePoints.isNotEmpty
                          ? polylinePoints.last
                          : (_currentLatLng ?? const LatLng(20.5937, 78.9629)),
                      zoom: polylinePoints.isNotEmpty
                          ? 16
                          : (_currentLatLng != null ? 16 : 4),
                    ),
                    onMapCreated: (controller) {
                      _mapController = controller;
                      _centerToCurrentIfNoRoute();
                    },
                    markers: markers,
                    polylines: {
                      if (polylinePoints.length > 1)
                        Polyline(
                          polylineId: const PolylineId('route'),
                          points: polylinePoints,
                          width: 6,
                          color: Theme.of(context).colorScheme.primary,
                          geodesic: true,
                          startCap: Cap.roundCap,
                          endCap: Cap.roundCap,
                          jointType: JointType.round,
                        ),
                    },
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: state.selectedSessionId == null
                        ? const Text('Select a session to view route details')
                        : selectedSession == null
                        ? const Text('Session details unavailable')
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Selected: ${DateFormat('dd MMM yyyy, HH:mm:ss').format(selectedSession.startTime)}',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              const SizedBox(height: 6),
                              if (startPoint != null)
                                Text(
                                  'Start: ${startPoint.latitude.toStringAsFixed(6)}, ${startPoint.longitude.toStringAsFixed(6)}',
                                ),
                              if (endPoint != null)
                                Text(
                                  'End: ${endPoint.latitude.toStringAsFixed(6)}, ${endPoint.longitude.toStringAsFixed(6)}',
                                ),
                              Text(
                                'Distance: ${totalDistanceKm.toStringAsFixed(2)} km',
                              ),
                            ],
                          ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: state.loading || state.tracking
                            ? null
                            : () => context.read<TrackingCubit>().startTracking(),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('Start Tracking'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: state.loading || !state.tracking
                            ? null
                            : () => context.read<TrackingCubit>().stopTracking(),
                        icon: const Icon(Icons.stop_circle_outlined),
                        label: const Text('Stop'),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Session History',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: state.sessions.isEmpty
                    ? const Center(child: Text('No sessions yet'))
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        itemCount: state.sessions.length,
                        itemBuilder: (context, index) {
                          final item = state.sessions[index];
                          final selected = item.sessionId == state.selectedSessionId;
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            color: selected
                                ? Theme.of(context).colorScheme.primaryContainer
                                : null,
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: item.synced
                                    ? Colors.green.shade100
                                    : Colors.orange.shade100,
                                child: Icon(
                                  item.synced
                                      ? Icons.cloud_done
                                      : Icons.cloud_upload_outlined,
                                  color: item.synced ? Colors.green : Colors.orange,
                                ),
                              ),
                              title: Text(
                                DateFormat(
                                  'dd MMM yyyy, HH:mm:ss',
                                ).format(item.startTime),
                              ),
                              subtitle: Text(
                                item.endTime != null
                                    ? 'Ended ${DateFormat('HH:mm:ss').format(item.endTime!)}'
                                    : 'Running',
                              ),
                              trailing: selected
                                  ? const Icon(Icons.check_circle)
                                  : const Icon(Icons.chevron_right),
                              onTap: () async {
                                final cubit = context.read<TrackingCubit>();
                                await cubit.selectSession(item.sessionId);
                                final p = cubit.state.selectedPoints;
                                if (p.isNotEmpty) {
                                  await _fitRouteBounds(
                                    p
                                        .map(
                                          (e) => LatLng(
                                            e.latitude,
                                            e.longitude,
                                          ),
                                        )
                                        .toList(),
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatusChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _StatusChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
