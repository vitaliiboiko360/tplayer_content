import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';

class InMemoryAudioSource extends StreamAudioSource {
  InMemoryAudioSource(this.bytes);
  final List<int> bytes;
  @override
  Future<StreamAudioResponse> request([int? start, int? end]) async {
    start ??= 0;
    end ??= bytes.length;
    return StreamAudioResponse(
      sourceLength: bytes.length,
      contentLength: end - start,
      offset: start,
      stream: Stream.value(bytes.sublist(start, end)),
      contentType: 'audio/mpeg',
    );
  }
}

sealed class AudioEvent {}

final class AddAudioSource extends AudioEvent {
  AddAudioSource(this.fileName, this.bytes);
  final List<int> bytes;
  String fileName;
}

final class AudioPlay extends AudioEvent {}

final class AudioPause extends AudioEvent {}

class AudioBloc extends Bloc<AudioEvent, AudioBlockState> {
  AudioBloc() : super(AudioBlockState()) {
    on<AddAudioSource>((event, emit) {
      state.fileName = event.fileName;
      try {
        _player.setAudioSource(InMemoryAudioSource(event.bytes));
      } catch (e) {
        state.isError = true;
        state.errorMessage = e.toString();
        emit(AudioBlockState.copyFrom(state));
      }
      if (state.isError) state.isError = false;
      if (state.errorMessage.isNotEmpty) state.errorMessage = '';
      state.isInitialized = true;
      emit(AudioBlockState.copyFrom(state));
    });

    on<AudioPlay>((event, emit) {
      if (!state.isInitialized) return;
      _player.play();
      state.isPlaying = true;
      emit(AudioBlockState.copyFrom(state));
    });

    on<AudioPause>((event, emit) {
      if (!state.isInitialized) return;
      _player.pause();
      state.isPlaying = false;
      emit(AudioBlockState.copyFrom(state));
    });
  }

  final _player = AudioPlayer();
  AudioPlayer get player => _player;
}

class AudioBlockState {
  AudioBlockState({
    this.isPlaying = false,
    this.isInitialized = false,
    this.fileName = '',
    this.audioDuration = 453.7,
    this.isError = false,
    this.errorMessage = '',
  });
  bool isPlaying;
  bool isInitialized;
  String fileName;
  double audioDuration;
  bool isError;
  String errorMessage;

  factory AudioBlockState.copyFrom(AudioBlockState other) {
    return AudioBlockState(
      isPlaying: other.isPlaying,
      isInitialized: other.isInitialized,
      fileName: other.fileName,
      audioDuration: other.audioDuration,
      isError: other.isError,
      errorMessage: other.errorMessage,
    );
  }
}
