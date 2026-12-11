import 'dart:convert';
import 'dart:typed_data';

import 'package:collection/collection.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:tplayer_content/data/model/text_line.dart';
import 'package:tplayer_content/file_picker/file_picker.dart';
import 'package:tplayer_content/page_main/content_block/content_block.dart';
import 'package:tplayer_content/state/text_file.dart';

class PageMain extends StatelessWidget {
  const PageMain({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => TextFileBloc()),
        BlocProvider(create: (BuildContext context) => ScrollChildBloc()),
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
  @override
  void initState() {
    _title = widget.title;
    super.initState();
  }

  void _onClickOpen(BuildContext context) {
    FilePicker.openFilePicker((Uint8List dataFromFile) {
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
                text: element['text'],
                order: index,
                id: index,
                audioStart: element['start'],
                audioEnd: element['end'],
              );
            }).toList(),
          ),
        );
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
      appBar: AppBarWithScrollChildrenInfo(widget.title),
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
