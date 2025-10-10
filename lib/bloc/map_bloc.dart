import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/route_repository.dart';
import 'map_event.dart';
import 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final RouteRepository repository;

  MapBloc(this.repository) : super(const MapState()) {
    on<MapPointSelected>(_onPointSelected);
    on<ResetMap>((event, emit) => emit(const MapState()));
  }

  // Handling point selection
  Future<void> _onPointSelected(MapPointSelected event, Emitter<MapState> emit) async {
    if (state.origin == null) {
      emit(state.copyWith(origin: event.point));
    } else if (state.destination == null) {
      emit(state.copyWith(destination: event.point, isLoading: true));

      try {
        final points = await repository.getRoutePoints(state.origin!, event.point);
        emit(state.copyWith(routePoints: points, isLoading: false));
      } catch (e) {
        emit(state.copyWith(isLoading: false, error: e.toString()));
      }
    } else {
      emit(const MapState(origin: null, destination: null, routePoints: []));
    }
  }
}