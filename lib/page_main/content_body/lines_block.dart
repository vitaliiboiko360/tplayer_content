import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/data/model/text_line.dart';
import 'package:tplayer_content/page_main/text_line/text_line.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/visibility_detector/render_visibility_detector.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector.dart';

typedef IndexInfo = ({int i, VisibilityInfo info});

class LinesBlock extends StatefulWidget {
  const LinesBlock({super.key});

  @override
  State<StatefulWidget> createState() => _LinesBlockState();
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

class _LinesBlockState extends State<LinesBlock> {
  late final ScrollController _controller;
  final List<GlobalKey> _keys = List<GlobalKey>.empty(growable: true);
  GlobalKey key(int i) {
    if (i < _keys.length) return _keys[i];
    _keys.addAll(
      List<GlobalKey>.generate((i - _keys.length) + 1, (_) => GlobalKey()),
    );
    return _keys[i];
  }

  final String _emptyLinesTitle = 'Open .json text file';

  double _topOffsetY = 0;

  @override
  void initState() {
    _controller = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((Duration duration) {
      final renderBox = context.findRenderObject() as RenderBox;
      final topOffseY = renderBox.localToGlobal(.zero).dy;
      _topOffsetY = topOffseY;
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateScrollTo(double correctPixels) => _controller.position.animateTo(
    correctPixels,
    duration: Duration(milliseconds: 100),
    curve: Curves.easeOut,
  );

  @override
  Widget build(BuildContext context) {
    List<TextLineDataModel> textLines = BlocProvider.of<TextFileBloc>(
      context,
      listen: true,
    ).state;

    if (textLines.isEmpty) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
        ),
        child: Row(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            SizedBox(
              height: 60,
              child: Text(
                _emptyLinesTitle,
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      );
    }
    int childCount = textLines.length;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ColorScheme.of(context).surfaceContainerHigh,
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          Expanded(
            child: Align(
              alignment: .topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 1000),
                child: ListView.custom(
                  controller: _controller,
                  childrenDelegate: CustomSliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      // BlocProvider.of<ScrollChildBloc>(
                      //   context,
                      //   listen: false,
                      // ).add(ScrollChildAdd(index));
                      // last item is filler of remaining space
                      if (index == (childCount)) {
                        return ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: 0,
                            maxHeight: MediaQuery.sizeOf(context).height / 2.5,
                          ),
                          child: Container(
                            color: ColorScheme.of(context).surfaceContainerHigh,
                          ),
                        );
                      }
                      if (index > (childCount + 1)) {
                        return null;
                      }
                      return VisibilityDetector(
                        key: key(index),
                        child: TextLine(textLines[index]),
                        onVisibilityChanged: (VisibilityInfo info) {
                          // TD: this callback is necessary, for the RenderVisibilityDetector.paint to set _layer
                          // that layer is used in _determineVisility to return VisibilityInfo
                        },
                      );
                    },
                    childCount: childCount + 1,
                    onFinishLayout: (int firstIndex, int secondIndex) {
                      // print('$firstIndex  - $secondIndex');
                      WidgetsBinding.instance.addPostFrameCallback((timestamp) {
                        IndexInfo? first;
                        IndexInfo? last;
                        for (
                          int i = firstIndex;
                          i < min(childCount, secondIndex);
                          i++
                        ) {
                          VisibilityInfo? info =
                              (_keys[i].currentContext?.findRenderObject()
                                      as RenderVisibilityDetector)
                                  .getInfo();
                          if (info.visibleFraction < 1 &&
                              info.visibleFraction > 0) {
                            if (first == null) {
                              first = (i: i, info: info);
                            } else if (last == null) {
                              last = (i: i, info: info);
                              break;
                            }
                          } else if (info.visibleFraction == 1) {
                            if (first == null) {
                              first = (i: i, info: info);
                            }
                          }
                        }
                        if (first != null &&
                            last != null &&
                            first.i < last.i &&
                            first.info.visibleFraction < 1) {
                          _animateScrollTo(
                            _controller.position.pixels +
                                (_topOffsetY - first.info.bottomRight.dy).abs(),
                          );
                          return;
                        } else if (first != null &&
                            first.info.visibleFraction < 1) {}
                      });
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
