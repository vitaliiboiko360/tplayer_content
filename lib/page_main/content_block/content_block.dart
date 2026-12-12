import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/visibility_detector/render_visibility_detector.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector_controller.dart';

class ContentBlock extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ContentBlockState();
}

typedef TopBottomCoords = (double, double);
typedef IndexInfo = ({int i, VisibilityInfo info});

class _ContentBlockState extends State<ContentBlock> {
  late final ScrollController _controller;

  final int _childCount = 20;

  late List<GlobalKey> _keys;

  GlobalKey key(int i) => _keys[i];
  final int _currentIndex = 0;
  final int _currentPixels = 0;

  late List<VisibilityInfo> _infos;

  void _onScroll() {
    // print(
    //   'pix=${_controller.position.pixels} \tmax= ${_controller.position.maxScrollExtent} min=${_controller.position.minScrollExtent} ',
    // );

    for (int i = 0; i < _keys.length; i++) {
      final currentContext = _keys[i].currentContext;
      if (currentContext == null) continue;
      final box = currentContext.findRenderObject() as RenderBox;

      final topLeft = box.localToGlobal(.zero).dy;
      double correctPixels = _controller.position.pixels - topLeft;
      // _controller.position.correctPixels(correctPixels);

      break;
    }
  }

  @override
  void initState() {
    _keys = List<GlobalKey>.generate(_childCount, (_) => GlobalKey());
    _infos = List<VisibilityInfo>.filled(
      _childCount,
      VisibilityInfo(key: Key(_id(0))),
    );
    _controller = ScrollController();
    _controller.addListener(_onScroll);
    super.initState();
  }

  String _id(int i) => 'vsbl-dtcr-wdgt-ctn-blk-$i';

  void _animateScrollTo(double correctPixels) => _controller.position.animateTo(
    correctPixels,
    duration: Duration(milliseconds: 100),
    curve: Curves.easeOut,
  );

  TopBottomCoords _getTopBottomVieportCoords(index) {
    BuildContext? currentContext;
    currentContext = _keys[index].currentContext;
    if (currentContext == null) return (0.0, 0.0);
    RenderBox? renderBox = currentContext.findRenderObject() as RenderBox?;
    if (renderBox == null) return (0.0, 0.0);
    double top = renderBox.localToGlobal(.zero).dy;
    // double bottom = renderBox!
    //     .localToGlobal(renderBox.size.bottomRight(.zero))
    //     .dy;
    return (top, 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.custom(
        controller: _controller,
        // scrollCacheExtent: ScrollCacheExtent.pixels(0),
        childrenDelegate: CustomSliverChildBuilderDelegate(
          (BuildContext context, int index) {
            BlocProvider.of<ScrollChildBloc>(
              context,
              listen: false,
            ).add(ScrollChildAdd(index));
            if (index == 0) {
              // print('i = ${index} ${_controller.position.pixels}');
            }
            // last item is filler of remaining space
            if (index == (_childCount)) {
              return ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: 0,
                  maxHeight: MediaQuery.sizeOf(context).height - 60,
                ),
                child: Container(
                  color: const Color.fromARGB(255, 230, 235, 240),
                ),
              );
            }
            if (index > (_childCount + 1)) {
              return null;
            }
            return VisibilityDetector(
              // key: Key(_id(index)),
              key: key(index),
              child: ScrollItem(index),
              onVisibilityChanged: (VisibilityInfo info) {},
            );
          },
          childCount: _childCount + 1,
          onFinishLayout: (int firstIndex, int secondIndex) {
            // print('$firstIndex  - $secondIndex');
            WidgetsBinding.instance.addPostFrameCallback((timestamp) {
              IndexInfo? first;
              IndexInfo? last;
              for (int i = firstIndex; i < secondIndex; i++) {
                VisibilityInfo? info =
                    (_keys[i].currentContext?.findRenderObject()
                            as RenderVisibilityDetector)
                        .getInfo();
                if (info.visibleFraction < 1 && info.visibleFraction > 0) {
                  // print('i === $i');
                  // print(info.toString());
                  if (first == null) {
                    first = (i: i, info: info);
                    // print(
                    //   'first i=$i topLeft ${first.info.topLeft.dy} botRight ${first.info.bottomRight.dy}',
                    // );
                  } else if (last == null) {
                    last = (i: i, info: info);
                    // print(
                    //   'last i=$i topLeft ${last.info.topLeft.dy} botRight ${last.info.bottomRight.dy}',
                    // );
                    break;
                  }
                } else if (info.visibleFraction == 1) {
                  if (first == null) {
                    first = (i: i, info: info);
                    // print(
                    //   'first i=$i visibleFraction = ${info.visibleFraction}',
                    // );
                  }
                }
              }
              if (first != null &&
                  last != null &&
                  first.i < last.i &&
                  first.info.visibleFraction < 1) {
                _animateScrollTo(
                  _controller.position.pixels +
                      (60 - first.info.bottomRight.dy).abs(),
                );
                return;
              } else if (first != null && first.info.visibleFraction < 1) {
                // _animateScrollTo(
                //   _controller.position.pixels - first.info.topLeft.dy,
                // );
              }
            });
          },
        ),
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

class CustomSliverChildBuilderDelegate extends SliverChildBuilderDelegate {
  CustomSliverChildBuilderDelegate(
    super.builder, {
    super.childCount,
    this.onFinishLayout,
  });

  void Function(int, int)? onFinishLayout;

  @override
  void didFinishLayout(int firstIndex, int lastIndex) {
    onFinishLayout?.call(firstIndex, lastIndex);
    super.didFinishLayout(firstIndex, lastIndex);
  }
}
