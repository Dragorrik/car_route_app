import 'package:car_route_app/core/constants/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CustomMarkerWidget {
  // Custom marker builder
 static Marker buildMarker(LatLng point, Color color) {
    return Marker(
      width: 40,
      height: 40,
      point: point,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.9),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Icon(Icons.location_on, color: AppColours.white),
      ),
    );
  }
}