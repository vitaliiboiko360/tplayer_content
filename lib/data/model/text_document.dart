import 'package:json_annotation/json_annotation.dart';

part 'text_document.g.dart';

@JsonSerializable()
class TextDocument {
  final String name;
  final String audio;
  final List<TextLineInfo> lines;

  TextDocument({required this.name, required this.audio, required this.lines});

  TextDocument.empty({this.name = '', this.audio = '', this.lines = const []});

  factory TextDocument.fromJson(Map<String, dynamic> json) =>
      _$TextDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$TextDocumentToJson(this);
}

@JsonSerializable()
class TextLineInfo {
  String text;
  double start;
  double end;

  TextLineInfo({required this.text, required this.start, required this.end});

  factory TextLineInfo.fromJson(Map<String, dynamic> json) =>
      _$TextLineInfoFromJson(json);

  Map<String, dynamic> toJson() => _$TextLineInfoToJson(this);
}
