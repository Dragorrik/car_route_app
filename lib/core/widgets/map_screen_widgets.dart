import 'package:car_route_app/bloc/map_bloc.dart';
import 'package:car_route_app/bloc/map_state.dart';
import 'package:car_route_app/core/constants/app_colours.dart';
import 'package:car_route_app/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/map_event.dart';

class MapScreenWidgets {
  // Top bar overlay
  static Widget topBarOverlay(MapState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: Container(
                key: ValueKey<String>(
                  state.origin == null
                      ? AppStrings.mapSelectStart
                      : state.destination == null
                      ? AppStrings.mapSelectDestination
                      : AppStrings.mapRouteSelected,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: AppColours.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColours.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.route,
                      color: AppColours.iconColor,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        state.origin == null
                            ? AppStrings.mapSelectStart
                            : state.destination == null
                            ? AppStrings.mapSelectDestination
                            : AppStrings.mapRouteSelected,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: AppColours.black,
                        ),
                      ),
                    ),
                    state.isLoading
                        ? Row(
                            children: [
                              const SizedBox(width: 15),
                              const SizedBox(
                                width: 26,
                                height: 26,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColours.loadingIndicatorColor,
                                ),
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Error message overlay
  static Widget errorMessageOverlay(MapState state) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 100.0),
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: AppColours.errorMessageColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            state.error!,
            style: const TextStyle(color: AppColours.white),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  // Bottom right floating action button
  static Widget floatingActionButton(BuildContext context) {
    return Column(
      children: [
        FloatingActionButton(
          heroTag: 'reset_btn',
          backgroundColor: Colors.white,
          onPressed: () {
            context.read<MapBloc>().add(ResetMap());
          },
          child: const Icon(Icons.refresh, color: AppColours.iconColor),
        ),
        const SizedBox(height: 12),
        FloatingActionButton(
          heroTag: 'loc_btn',
          backgroundColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Center(child: Text(AppStrings.gpsFeatureComingSoon)),
              ),
            );
          },
          child: const Icon(Icons.my_location, color: AppColours.iconColor),
        ),
      ],
    );
  }
}
