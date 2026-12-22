import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'selection_audio.freezed.dart';

sealed class SelectionAudioEvent {}

final class SelectionAudioUpdate extends SelectionAudioEvent {
  SelectionAudioUpdate(this.start, this.end);
  double start;
  double end;
}

final class SelectionAudioUpdateStart extends SelectionAudioEvent {
  SelectionAudioUpdateStart(this.start);
  double start;
}

final class SelectionAudioUpdateEnd extends SelectionAudioEvent {
  SelectionAudioUpdateEnd(this.end);
  double end;
}

final class SelectionAudioCalculateNewStartAndEnd extends SelectionAudioEvent {
  SelectionAudioCalculateNewStartAndEnd(this.start);
  double start;
}

class SelectionAudioBloc
    extends Bloc<SelectionAudioEvent, SelectionAudioState> {
  SelectionAudioBloc() : super(SelectionAudioState()) {
    on<SelectionAudioUpdate>((event, emit) {
      emit(state.copyWith(start: event.start, end: event.end));
    });
    on<SelectionAudioUpdateStart>(
      (event, emit) => emit(state.copyWith(start: event.start)),
    );
    on<SelectionAudioUpdateEnd>(
      (event, emit) => emit(state.copyWith(end: event.end)),
    );
  }
}

@freezed
sealed class SelectionAudioState with _$SelectionAudioState {
  const factory SelectionAudioState.withValues({
    required double start,
    required double end,
  }) = _SelectionAudioState;

  factory SelectionAudioState() =>
      SelectionAudioState.withValues(start: 0, end: 60);
}
