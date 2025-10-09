import 'package:car_route_app/bloc/map_event.dart';
import 'package:car_route_app/bloc/map_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  MapBloc() : super(MapState()) {
    on<MapTapped>(_onMapTapped);
    on<ClearMap>(_onClearMap);
  }

  Future<void> _onMapTapped(MapTapped event, Emitter<MapState> emit) async {
    
  }
  void _onClearMap(ClearMap event, Emitter<MapState> emit) {
    emit(MapState());
  }
}
