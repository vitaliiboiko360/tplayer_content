import 'dart:convert';
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:tplayer_content/data/model/text_document.dart';

import 'package:tplayer_content/data/model/text_line.dart';
import 'package:tplayer_content/file_picker/file_picker.dart';
import 'package:tplayer_content/page_main/content_body/content_body.dart';
import 'package:tplayer_content/state/active_tile_index.dart';
import 'package:tplayer_content/state/text_file.dart';

class PageMain extends StatelessWidget {
  const PageMain({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => TextFileBloc()),
        BlocProvider(create: (BuildContext context) => ScrollChildBloc()),
        BlocProvider(create: (BuildContext context) => ActiveTileIndexBloc()),
      ],
      child: Main(),
    );
  }
}

class Main extends StatefulWidget {
  const Main({super.key});
  final String title = 'Open .mp3 audio file and .json file with text lines';
  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  String _title = '';
  TextDocument _textDocument = TextDocument.empty();
  @override
  void initState() {
    _title = widget.title;
    super.initState();
  }

  void _onClickOpen(BuildContext context) {
    void onFileJson(Uint8List dataFromFile) {
      try {
        final json = jsonDecode(utf8.decode(dataFromFile));
        setState(() {
          _title = json['name'] as String;
        });
        List<dynamic> lines = json['lines'];
        BlocProvider.of<TextFileBloc>(context).add(
          TextFileUpdate(
            lines.mapIndexed((index, element) {
              return TextLineDataModel(
                text: element['text'] as String,
                order: index,
                id: index,
                audioStart: (element['start'] as num).toDouble(),
                audioEnd: (element['end'] as num).toDouble(),
              );
            }).toList(),
          ),
        );
        _textDocument = TextDocument(
          name: json['name'],
          audio: json['audio'],
          lines: const [],
        );
      } catch (e) {
        print(e.toString());
        final List<TextLineDataModel> data = List<TextLineDataModel>.empty(
          growable: true,
        );
        data.add(TextLineDataModel(text: e.toString()));
        BlocProvider.of<TextFileBloc>(context).add(TextFileUpdate(data));
      }
    }

    void onFileMp3(Uint8List dataFromFile, String fileName) {
      BlocProvider.of<AudioBloc>(context)
          .add(AddAudioSource(fileName, dataFromFile as List<int>));
    }

    FilePicker.openFilePicker((PlatformFile platformFile) {
      if (platformFile.extension == 'json') {
        platformFile.readAsBytes().then((Uint8List data) {
          onFileJson.call(data);
        });
      }
      if (platformFile.extension == 'mp3') {
        platformFile.readAsBytes().then((Uint8List data) {
          onFileMp3.call(data, platformFile.name);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorScheme.of(context).surfaceContainerHigh,
      appBar: AppBarWithScrollChildrenInfo(widget.title),
      body: ContentBody(),
      floatingActionButton: Align(
        alignment: .topCenter,
        child: ConstrainedBox(
          constraints: .new(maxWidth: 1260),
          child: Stack(
            children: [
              Align(
                alignment: .topLeft,
                child: Padding(
                  padding: .all(30),
                  child: FloatingActionButton(
                    onPressed: () => _onClickOpen(context),
                    tooltip: 'Open',
                    child: const Icon(Icons.file_open),
                  ),
                ),
              ),
              Align(
                alignment: .topRight,
                child: Padding(
                  padding: .directional(start: 30, top: 30, end: 0, bottom: 30),
                  child: FloatingActionButton(
                    onPressed:
                        BlocProvider.of<TextFileBloc>(context).state.isEmpty
                        ? null
                        : () {
                            TextDocument textDocument = TextDocument(
                              name: _textDocument.name,
                              audio: _textDocument.audio,
                              lines: BlocProvider.of<TextFileBloc>(context)
                                  .state
                                  .map(
                                    (e) => TextLineInfo(
                                      text: e.text,
                                      start: e.audioStart,
                                      end: e.audioEnd,
                                    ),
                                  )
                                  .toList(),
                            );
                            FilePicker.saveFile(
                              utf8.encode(textDocument.toString()),
                              textDocument.name,
                            );
                          },
                    foregroundColor: ThemeData.light().disabledColor,
                    tooltip: 'Save',
                    child: const Icon(Icons.file_download),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppBarWithScrollChildrenInfo extends StatelessWidget
    implements PreferredSizeWidget {
  const AppBarWithScrollChildrenInfo(this._title, {super.key, this.bottom});
  final String _title;
  final PreferredSizeWidget? bottom;
  @override
  Widget build(BuildContext context) {
    final List<int> childrenIndices = BlocProvider.of<ScrollChildBloc>(
      context,
      listen: true,
    ).state;
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      centerTitle: true,
      toolbarHeight: 60,
      title: Row(
        mainAxisAlignment: .center,
        spacing: 10,
        children: [Text(_title), Text(childrenIndices.join(' - '))],
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0.0));
}
