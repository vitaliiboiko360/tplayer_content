import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'selection_audio.freezed.dart';

sealed class SelectionAudioEvent {}

final class SelectionAudioUpdate extends SelectionAudioEvent {
  SelectionAudioUpdate(this.start, this.end);
  double start;
  double end;
}

class SelectionAudioBloc
    extends Bloc<SelectionAudioEvent, SelectionAudioState> {
  SelectionAudioBloc() : super(SelectionAudioState()) {
    on<SelectionAudioUpdate>((event, emit) {
      emit(SelectionAudioState());
    });
  }
}

@freezed
sealed class SelectionAudioState with _$SelectionAudioState {
  const factory SelectionAudioState._({
    required double start,
    required double end,
  }) = _SelectionAudioState;

  factory SelectionAudioState() => SelectionAudioState._(start: 0, end: 0);
}
