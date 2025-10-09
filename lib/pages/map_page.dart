import 'package:car_route_app/bloc/map_bloc.dart';
import 'package:car_route_app/bloc/map_event.dart';
import 'package:car_route_app/bloc/map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Car Route Planner')),
      body: BlocBuilder<MapBloc, MapState>(
        builder: (context, state) {
          return Stack(
            children: [
              FlutterMap(
                options: MapOptions(
                  initialCenter: const LatLng(23.8103, 90.4125), // Dhaka default
                  initialZoom: 13,
                  onTap: (tapPosition, point) {
                    context.read<MapBloc>().add(MapPointSelected(point));
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.car_route_app',
                  ),
                  if (state.routePoints.isNotEmpty)
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: state.routePoints,
                          strokeWidth: 5,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  MarkerLayer(
                    markers: [
                      if (state.origin != null)
                        Marker(
                          point: state.origin!,
                          width: 40,
                          height: 40,
                          child: const Icon(Icons.location_on, color: Colors.green),
                        ),
                      if (state.destination != null)
                        Marker(
                          point: state.destination!,
                          width: 40,
                          height: 40,
                          child: const Icon(Icons.flag, color: Colors.red),
                        ),
                    ],
                  ),
                ],
              ),
              if (state.isLoading)
                const Center(child: CircularProgressIndicator()),
              if (state.error != null)
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: Card(
                    color: Colors.redAccent,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        state.error!,
                        style: const TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<MapBloc>().add(ResetMap()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}