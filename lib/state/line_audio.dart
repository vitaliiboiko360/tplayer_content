import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'line_audio.freezed.dart';

sealed class LineAudioEvent {}

final class LineAudioUpdate extends LineAudioEvent {
  LineAudioUpdate(this.audioStart, this.audioEnd);
  double audioStart;
  double audioEnd;
}

final class LineAudioUpdateStart extends LineAudioEvent {
  LineAudioUpdateStart(this.audioStart);
  double audioStart;
}

final class LineAudioUpdateEnd extends LineAudioEvent {
  LineAudioUpdateEnd(this.audioEnd);
  double audioEnd;
}

class LineAudioBloc extends Bloc<LineAudioEvent, LineAudioState> {
  LineAudioBloc() : super(LineAudioState()) {
    on<LineAudioUpdate>((event, emit) {
      emit(
        state.copyWith(audioStart: event.audioStart, audioEnd: event.audioEnd),
      );
    });
    on<LineAudioUpdateStart>(
      (event, emit) => emit(state.copyWith(audioStart: event.audioStart)),
    );
    on<LineAudioUpdateEnd>(
      (event, emit) => emit(state.copyWith(audioEnd: event.audioEnd)),
    );
  }
}

@freezed
sealed class LineAudioState with _$LineAudioState {
  const factory LineAudioState.withValues({
    required double audioStart,
    required double audioEnd,
  }) = _LineAudioState;

  factory LineAudioState() =>
      LineAudioState.withValues(audioStart: 0, audioEnd: 0);
}
