import 'package:flutter/material.dart';
import 'package:tplayer_content/page_main/content_block/content_block.dart';

class PageMain extends StatefulWidget {
  const PageMain({super.key});
  final String title = 'tplayer editor';
  @override
  State<PageMain> createState() => _PageMainState();
}

class _PageMainState extends State<PageMain> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text(widget.title),
      ),
      body: ContentBlock(),
      floatingActionButton: Stack(
        children: [
          Align(
            alignment: .topLeft,
            child: Padding(
              padding: .all(30),
              child: FloatingActionButton(
                onPressed: _incrementCounter,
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
