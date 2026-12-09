import 'package:flutter/material.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContentBlock extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ContentBlockState();
}

class _ContentBlockState extends State<ContentBlock> {
  late final ScrollController _controller;

  void _onScroll() {}

  @override
  void initState() {
    _controller = ScrollController();
    _controller.addListener(_onScroll);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.custom(
        controller: _controller,
        childrenDelegate: SliverChildBuilderDelegate((
          BuildContext context,
          int index,
        ) {
          BlocProvider.of<ScrollChildBloc>(
            context,
            listen: false,
          ).add(ScrollChildAdd(index));
          print('SliverChildBuilderDelegate builder index == $index');
          return ScrollItem(index);
        }, childCount: 10),
      ),
    );
  }
}

class ScrollItem extends StatefulWidget {
  ScrollItem(this.index, {super.key});
  int index;

  @override
  State<ScrollItem> createState() => _ScrollItemState();
}

class _ScrollItemState extends State<ScrollItem> {
  void Function()? onDispose;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    if (mounted == false) {
      if (onDispose != null) onDispose!();
    }
    super.didChangeDependencies();
  }

  @override
  void initState() {
    onDispose = () =>
        BlocProvider.of<ScrollChildBloc>(context)
            .add(ScrollChildDelete(widget.index));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
      ),
      child: SizedBox(
        height: 200,
        child: Align(
          alignment: .center,
          child: Text(widget.index.toString(), style: TextStyle(fontSize: 26)),
        ),
      ),
    );
  }
}
