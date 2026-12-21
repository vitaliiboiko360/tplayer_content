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

class TextFileBloc extends Bloc<TextFileEvent, List<TextLineDataModel>> {
  TextFileBloc() : super(<TextLineDataModel>[]) {
    on<TextFileUpdate>((event, emit) {
      emit(event.data);
    });
    on<TextFileAddElementAt>((event, emit) {
      if (event.index < state.length) {
        state.insert(event.index, TextLineDataModel(text: ''));
      } else {
        state.add(TextLineDataModel(text: ''));
      }
      if (_callbackOnInsertAt != null) {
        _callbackOnInsertAt!.call(event.index);
      }
      emit(List.from(state));
    });

    on<TextFileDeleteElementAt>(((event, emit) {
      if (event.index < state.length) {
        state.removeAt(event.index);
        emit(List.from(state));
      }
    }));
  }

  Function(int)? _callbackOnInsertAt;

  void setCallbackOnInsertAt(Function(int) callback) {
    _callbackOnInsertAt = callback;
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
