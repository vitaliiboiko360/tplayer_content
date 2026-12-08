import 'dart:convert';
import 'dart:typed_data';

import 'package:collection/collection.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/data/model/text_line.dart';
import 'package:tplayer_content/file_picker/file_picker.dart';
import 'package:tplayer_content/page_main/content_block/content_block.dart';
import 'package:tplayer_content/state/text_file.dart';

class PageMain extends StatefulWidget {
  const PageMain({super.key});
  final String title = 'Open .mp3 audio file and .json file with text lines';
  @override
  State<PageMain> createState() => _PageMainState();
}

class _PageMainState extends State<PageMain> {
  String _title = '';
  @override
  void initState() {
    _title = widget.title;
    super.initState();
  }

  void _onClickOpen(BuildContext context) {
    FilePicker.openFilePicker((Uint8List dataFromFile) {
      try {
        final json = jsonDecode(dataFromFile.toString());
        List<dynamic> texts = json['texts'];
        texts.mapIndexed((index, element) {
          return TextLineDataModel(
            text: element.text,
            order: index,
            id: index,
            audioStart: element.start,
            audioEnd: element.end,
          );
        }).toList();
      } catch (e) {
        print(e.toString());
        final List<TextLineDataModel> data = List<TextLineDataModel>.empty(
          growable: true,
        );
        data.add(TextLineDataModel(text: e.toString()));
        BlocProvider.of<TextFileBloc>(context).add(TextFileUpdate(data));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text(_title),
      ),
      body: ContentBlock(),
      floatingActionButton: Stack(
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
        ],
      ),
    );
  }
}
