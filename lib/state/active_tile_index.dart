import 'package:flutter_bloc/flutter_bloc.dart';

sealed class ActiveTileIndexEvent {}

final class ActiveTileIndexUpdate extends ActiveTileIndexEvent {
  ActiveTileIndexUpdate(this.index);
  int index;
}

class ActiveTileIndexBloc extends Bloc<ActiveTileIndexEvent, int> {
  ActiveTileIndexBloc() : super(-1) {
    on<ActiveTileIndexUpdate>((event, emit) {
      emit(event.index);
    });
  }
}
