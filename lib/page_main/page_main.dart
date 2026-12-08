import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:tplayer_content/file_picker/file_picker.dart';
import 'package:tplayer_content/page_main/content_block/content_block.dart';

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

  void _onClickOpen() {
    FilePicker.openFilePicker((Uint8List dataFromFile) {
      try {} catch (e) {
        print(e.toString());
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
                onPressed: _onClickOpen,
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
