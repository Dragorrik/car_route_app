import 'package:car_route_app/core/widgets/custom_map_widget.dart';
import 'package:car_route_app/core/widgets/map_screen_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/map_bloc.dart';
import '../bloc/map_state.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MapBloc, MapState>(
        builder: (context, state) {
          return Stack(
            children: [
              // Map
              CustomMapWidget.buildMap(context, state),

              // Top bar overlay
              Positioned(
                top: 50,
                left: 0,
                right: 0,
                child: MapScreenWidgets.topBarOverlay(state),
              ),

              // Bottom-right buttons
              Positioned(
                bottom: 30,
                right: 20,
                child: MapScreenWidgets.floatingActionButton(context),
              ),

              // Error message overlay
              if (state.error != null)
                MapScreenWidgets.errorMessageOverlay(state),
            ],
          );
        },
      ),
    );
  }
}
