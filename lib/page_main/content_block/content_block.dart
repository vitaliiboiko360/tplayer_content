import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector_controller.dart';

class ContentBlock extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ContentBlockState();
}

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

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.custom(
        controller: _controller,
        scrollCacheExtent: ScrollCacheExtent.pixels(0),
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
              key: Key(_id(index)),
              child: ScrollItem(index, key: key(index)),
              onVisibilityChanged: (VisibilityInfo info) {
                _infos[index] = info;
                return;
                if (info.visibleFraction < 1) {
                  // print(info.topLeft.toString());
                  // print(info.bottomRight.toString());
                  // print(info.toString());
                  if (info.topLeft.dy < 0) {
                    print(
                      'i== $index  vis fract = ${info.visibleFraction} topLeft.dy=${info.topLeft.dy}',
                    );
                    print(
                      'pixels before correction = ${_controller.position.pixels}',
                    );
                    if (index < (_childCount - 1)) {
                      final currentContext = _keys[index + 1].currentContext;
                      if (currentContext == null) return;
                      final box =
                          currentContext.findRenderObject() as RenderBox;
                      double correctPixels =
                          _controller.position.pixels +
                          (box.localToGlobal(.zero).dy - 60);
                      print('cor pix = $correctPixels');
                      _animateScrollTo(correctPixels);
                    } else if (index == (_childCount - 1)) {
                      double correctPixels =
                          _controller.position.pixels -
                          ((info.topLeft.dy).abs() + 60);
                      print('cor pix = $correctPixels');
                      _animateScrollTo(correctPixels);
                    }
                  }
                }
              },
            );
          },
          childCount: _childCount + 1,
          onFinishLayout: (int firstIndex, int secondIndex) {
            print('$firstIndex  - $secondIndex');
            VisibilityDetectorController.instance.notifyNow();
            return;
            if (_infos[firstIndex].visibleFraction < 1 &&
                firstIndex < _keys.length - 1) {
              print('before context');

              if (_keys.isEmpty) {
                print('empty keys');
                return;
              }
              print(_keys[firstIndex + 1].toString());
              BuildContext? currentContext;
              try {
                currentContext = _keys[firstIndex + 1].currentContext;
                print('try current context');
              } catch (e) {
                print(e);
                return;
              }
              print('checking currentContext');
              if (currentContext == null) return;

              print('currentContext != null');

              RenderBox? renderBox;
              try {
                renderBox = currentContext.findRenderObject() as RenderBox?;
                print('try render box');
              } catch (e) {
                print(e);
                return;
              }

              if (renderBox == null) {
                print('rednerBox is null return');
                return;
              }
              final topLeft = renderBox.localToGlobal(.zero).dy;
              try {
                print('before controller scroll attempt');
                _animateScrollTo(_controller.position.pixels - (topLeft - 60));
                print('at last controller scroll');
              } catch (e) {
                print(e);
                return;
              }
            }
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
