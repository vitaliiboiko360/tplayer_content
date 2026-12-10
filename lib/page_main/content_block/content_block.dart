import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector.dart';

class ContentBlock extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ContentBlockState();
}

class _ContentBlockState extends State<ContentBlock> {
  late final ScrollController _controller;

  int _childCount = 20;

  final List<GlobalKey> _keys = List<GlobalKey>.empty(growable: true);

  GlobalKey key(int i) => _keys[i];
  GlobalKey assignNewKey() {
    GlobalKey newKey = GlobalKey();
    _keys.add(newKey);
    return newKey;
  }

  void _onScroll() {
    print(
      'pix=${_controller.position.pixels} \tmax= ${_controller.position.maxScrollExtent} min=${_controller.position.minScrollExtent} ',
    );
  }

  @override
  void initState() {
    _controller = ScrollController();
    _controller.addListener(_onScroll);
    super.initState();
  }

  String _id(int i) => 'vsbl-dtcr-wdgt-ctn-blk-$i';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.custom(
        controller: _controller,
        scrollCacheExtent: ScrollCacheExtent.pixels(0),
        childrenDelegate: SliverChildBuilderDelegate((
          BuildContext context,
          int index,
        ) {
          BlocProvider.of<ScrollChildBloc>(
            context,
            listen: false,
          ).add(ScrollChildAdd(index));
          if (index == 0) {
            print('i = ${index} ${_controller.position.pixels}');
          }
          if (index == (_childCount - 1)) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: 0,
                maxHeight: MediaQuery.sizeOf(context).height - 50 - (250 * 2),
              ),
              child: Container(color: const Color.fromARGB(255, 230, 235, 240)),
            );
          }
          return VisibilityDetector(
            key: Key(_id(index)),
            child: ScrollItem(index, key: assignNewKey()),
            onVisibilityChanged: (VisibilityInfo info) {
              if (info.visibleFraction < 1) {
                print('i== $index  vis fract = ${info.visibleFraction}');
                print(info.toString());
              }
            },
          );
        }, childCount: _childCount),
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

  late ScrollChildBloc _bloc;

  @override
  void dispose() {
    // print('widget.dispose = ${widget.index}');
    _bloc.add(ScrollChildDelete(widget.index));
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    _bloc = BlocProvider.of<ScrollChildBloc>(context);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    onDispose = () {
      print('dispose = ${widget.index}');
      BlocProvider.of<ScrollChildBloc>(context)
          .add(ScrollChildDelete(widget.index));
    };

    super.initState();
  }

  double _getHeight() {
    return 150 + (50 * (widget.index % 3));
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
      ),
      child: SizedBox(
        height: _getHeight(),
        child: Align(
          alignment: .center,
          child: Text(widget.index.toString(), style: TextStyle(fontSize: 26)),
        ),
      ),
    );
  }
}

void _runOnReadyPositionOffset(
  BuildContext context,
  void Function(Offset) onReadyOffset,
) {
  if (!context.mounted) return;

  final renderBox = context.findRenderObject() as RenderBox?;
  if (renderBox != null) {
    onReadyOffset(renderBox.localToGlobal(Offset.zero));
  }
  // Wait until the frame is rendered so the RenderBox has a size and position
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      onReadyOffset(renderBox.localToGlobal(Offset.zero));
    }
  });
}
