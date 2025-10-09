import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class RouteRepository {
  final apiKey = dotenv.env['ORS_API_KEY']!;

  Future<List<LatLng>> getRoutePoints(LatLng start, LatLng end) async {
    final url = Uri.parse(
      'https://api.openrouteservice.org/v2/directions/driving-car'
      '?api_key=$apiKey'
      '&start=${start.longitude},${start.latitude}'
      '&end=${end.longitude},${end.latitude}',
    );

    final response = await http.get(url);

    print('HTTP Status: ${response.statusCode}');
    print('HTTP Body: ${response.body}');

    if (response.statusCode != 200) {
      throw Exception('ORS request failed: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    final coords = data['features'][0]['geometry']['coordinates'] as List;

    return coords.map((c) => LatLng(c[1], c[0])).toList();
  }
}