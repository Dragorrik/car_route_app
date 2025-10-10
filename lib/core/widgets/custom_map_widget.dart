import 'package:car_route_app/bloc/map_bloc.dart';
import 'package:car_route_app/bloc/map_event.dart';
import 'package:car_route_app/bloc/map_state.dart';
import 'package:car_route_app/core/constants/app_colours.dart';
import 'package:car_route_app/core/constants/app_strings.dart';
import 'package:car_route_app/core/widgets/custom_marker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CustomMapWidget {
  // Custom map widget
  static Widget buildMap(BuildContext context, MapState state) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: const LatLng(23.8103, 90.4125), // Dhaka
        initialZoom: 13,
        onTap: (tapPosition, point) {
          context.read<MapBloc>().add(MapPointSelected(point));
        },
      ),
      children: [
        TileLayer(
          urlTemplate: AppStrings.urlTemplate,
          subdomains: const ['a', 'b', 'c'],
          userAgentPackageName: AppStrings.userAgentPackageName,
        ),
        if (state.routePoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(
                points: state.routePoints,
                strokeWidth: 5,
                color: AppColours.iconColor,
              ),
            ],
          ),
        MarkerLayer(
          markers: [
            if (state.origin != null)
              CustomMarkerWidget.buildMarker(
                state.origin!,
                AppColours.markerColorOne,
              ),
            if (state.destination != null)
              CustomMarkerWidget.buildMarker(
                state.destination!,
                AppColours.markerColorTwo,
              ),
          ],
        ),
      ],
    );
  }
}
