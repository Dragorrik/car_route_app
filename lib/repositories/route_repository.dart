import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:open_route_service/open_route_service.dart';
import 'package:latlong2/latlong.dart';

class RouteRepository {
  final apiKey = dotenv.env['ORS_API_KEY']!;

  Future<List<LatLng>> getRoutePoints(LatLng start, LatLng end) async {
    final OpenRouteService client = OpenRouteService(apiKey: apiKey);

    final List<ORSCoordinate> routeCoordinates =
        await client.directionsRouteCoordsGet(
      startCoordinate: ORSCoordinate(latitude: start.latitude, longitude: start.longitude),
      endCoordinate: ORSCoordinate(latitude: end.latitude, longitude: end.longitude),
    );

    return routeCoordinates
        .map((coord) => LatLng(coord.latitude, coord.longitude))
        .toList();
  }
}