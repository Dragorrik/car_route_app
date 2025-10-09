import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class MapEvent {}

class MapTapped extends MapEvent {
  final LatLng position;
  MapTapped(this.position);
}

class ClearMap extends MapEvent {}