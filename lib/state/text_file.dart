import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/data/model/text_line.dart';

sealed class TextFileEvent {}

final class TextFileUpdate extends TextFileEvent {
  TextFileUpdate(this.data);
  List<TextLineDataModel> data = [];
}

final class TextFileAddElementAt extends TextFileEvent {
  TextFileAddElementAt(this.index);
  int index;
}

final class TextFileDeleteElementAt extends TextFileEvent {
  TextFileDeleteElementAt(this.index);
  int index;
}

final class TextFileUpdateTextOfElementAt extends TextFileEvent {
  TextFileUpdateTextOfElementAt(this.text, this.index);
  String text;
  int index;
}

class TextFileBloc extends Bloc<TextFileEvent, List<TextLineDataModel>> {
  TextFileBloc() : super(<TextLineDataModel>[]) {
    on<TextFileUpdate>((event, emit) {
      emit(event.data);
    });
    on<TextFileAddElementAt>((event, emit) {
      int index = 0;
      if (event.index < state.length) {
        state.insert(event.index, TextLineDataModel(text: ''));
        index = event.index;
      } else {
        state.add(TextLineDataModel(text: ''));
        index = state.length - 1;
      }
      if (_onInsertAt != null) {
        _onInsertAt!.call(index);
      }
      emit(List.from(state));
    });

    on<TextFileDeleteElementAt>(((event, emit) {
      if (event.index < state.length) {
        state.removeAt(event.index);
        if (_onDeleteAt != null) {
          _onDeleteAt!.call(event.index);
        }
        emit(List.from(state));
      }
    }));

    on<TextFileUpdateTextOfElementAt>((event, emit) {
      if (event.index < state.length) {
        state[event.index] = state[event.index].copyWith(text: event.text);
        emit(List.from(state));
      }
    });
  }

  Function(int)? _onInsertAt;
  Function(int)? _onDeleteAt;

  void setCallbackOnInsertAt(Function(int) onInsertAt) {
    _onInsertAt = onInsertAt;
  }

  void setCallbackOnDeleteAt(Function(int) onDeleteAt) {
    _onDeleteAt = onDeleteAt;
  }
}

sealed class ScrollChildEvent {}

final class ScrollChildAdd extends ScrollChildEvent {
  ScrollChildAdd(this.data);
  int data = -1;
}

final class ScrollChildDelete extends ScrollChildEvent {
  ScrollChildDelete(this.data);
  int data = -1;
}

class ScrollChildBloc extends Bloc<ScrollChildEvent, List<int>> {
  ScrollChildBloc() : super(<int>[]) {
    on<ScrollChildAdd>((event, emit) {
      emit(
        List<int>.from(state, growable: true)
          ..remove(event.data)
          ..add(event.data),
      );
    });
    on<ScrollChildDelete>((event, emit) {
      emit(List<int>.from(state, growable: true)..remove(event.data));
    });
  }
}
