import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/data/model/text_line.dart';

sealed class TextFileEvent {}

final class TextFileUpdate extends TextFileEvent {
  TextFileUpdate(this.data);
  List<TextLineDataModel> data = [];
}

class TextFileBloc extends Bloc<TextFileEvent, List<TextLineDataModel>> {
  TextFileBloc() : super(<TextLineDataModel>[]) {
    on<TextFileUpdate>((event, emit) {
      emit(event.data);
    });
  }
}
