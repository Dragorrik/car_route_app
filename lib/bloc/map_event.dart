import 'package:latlong2/latlong.dart';

abstract class MapEvent {}

class MapPointSelected extends MapEvent {
  final LatLng point;
  MapPointSelected(this.point);
}

class ResetMap extends MapEvent {}