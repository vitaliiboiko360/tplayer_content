import 'package:flutter/material.dart';

class ContentBlock extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ContentBlockState();
}

class _ContentBlockState extends State<ContentBlock> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          const Text('You have pushed the button this many times:'),
          Text('', style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    );
  }
}
