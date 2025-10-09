import 'package:latlong2/latlong.dart';

class MapState {
  final LatLng? origin;
  final LatLng? destination;
  final List<LatLng> routePoints;
  final bool isLoading;
  final String? error;

  const MapState({
    this.origin,
    this.destination,
    this.routePoints = const [],
    this.isLoading = false,
    this.error,
  });

  MapState copyWith({
    LatLng? origin,
    LatLng? destination,
    List<LatLng>? routePoints,
    bool? isLoading,
    String? error,
  }) {
    return MapState(
      origin: origin ?? this.origin,
      destination: destination ?? this.destination,
      routePoints: routePoints ?? this.routePoints,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}