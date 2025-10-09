import 'package:car_route_app/bloc/map_event.dart';
import 'package:car_route_app/bloc/map_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  MapBloc() : super( MapState()) {
    on<MapPointSelected>(_onPointSelected);
    on<ResetMap>((event, emit) => emit( MapState()));
  }

  Future<void> _onPointSelected(MapPointSelected event, Emitter<MapState> emit) async {

  }
}
