// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TextDocument _$TextDocumentFromJson(Map<String, dynamic> json) => TextDocument(
  name: json['name'] as String,
  audio: json['audio'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => TextLineInfo.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TextDocumentToJson(TextDocument instance) =>
    <String, dynamic>{
      'name': instance.name,
      'audio': instance.audio,
      'lines': instance.lines,
    };

TextLineInfo _$TextLineInfoFromJson(Map<String, dynamic> json) => TextLineInfo(
  text: json['text'] as String,
  start: (json['start'] as num).toDouble(),
  end: (json['end'] as num).toDouble(),
);

Map<String, dynamic> _$TextLineInfoToJson(TextLineInfo instance) =>
    <String, dynamic>{
      'text': instance.text,
      'start': instance.start,
      'end': instance.end,
    };
