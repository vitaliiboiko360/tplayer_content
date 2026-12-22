import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:tplayer_content/data/model/text_line.dart';
import 'package:tplayer_content/state/active_tile_index.dart';
import 'package:tplayer_content/state/line_audio.dart';
import 'package:tplayer_content/state/selection_audio.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:defer_pointer/defer_pointer.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

var tapRegionGroupId = (int index) => 'text-line-group-id-$index';

class TextLine extends StatefulWidget {
  const TextLine(this.textLineDataModel, this.index, {super.key});
  final TextLineDataModel textLineDataModel;
  final int index;
  @override
  State<StatefulWidget> createState() => _StateTextLine();
}

class _StateTextLine extends State<TextLine>
    with SingleTickerProviderStateMixin {
  late DeferredPointerHandlerLink _link;
  late final Animation<double> _animationRejectDelete;
  late AnimationController _controllerAnimationRejectDelete;

  bool get _isActive =>
      widget.index ==
      BlocProvider.of<ActiveTileIndexBloc>(context, listen: true).state;
  @override
  void initState() {
    _link = DeferredPointerHandlerLink();
    _controllerAnimationRejectDelete = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 100),
      value: 0.5,
    );

    _animationRejectDelete = Tween(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _controllerAnimationRejectDelete,
        curve: Curves.easeInOut,
      ),
    );
    BlocProvider.of<ActiveTileIndexBloc>(context).stream.listen((int index) {
      if (!mounted) return;
      if (index != widget.index) return;

      double lineStart = widget.textLineDataModel.audioStart;
      double lineEnd = widget.textLineDataModel.audioEnd;
      final audioDuration = BlocProvider.of<AudioBloc>(context)
          .state
          .audioDuration;
      double newEnd = 0;
      while (newEnd <= lineEnd) {
        newEnd += 30;
      }
      newEnd = min(newEnd, audioDuration);
      double newStart = max(0, newEnd - 60);
      BlocProvider.of<SelectionAudioBloc>(context)
          .add(SelectionAudioUpdate(newStart, newEnd));
      BlocProvider.of<LineAudioBloc>(context)
          .add(LineAudioUpdate(lineStart, lineEnd));
    });
    super.initState();
  }

  @override
  void dispose() {
    _link.dispose();
    _controllerAnimationRejectDelete.dispose();
    super.dispose();
  }

  Color _actCol(Color fst, Color snd) => _isActive ? fst : snd;

  Widget _flexible(int flexValue, Widget child) =>
      Flexible(flex: flexValue, fit: FlexFit.tight, child: child);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .symmetric(
        vertical: _isActive ? 20 : 0,
        horizontal: _isActive ? 20 : 0,
      ),
      child: DeferredPointerHandler(
        link: _link,
        child: Center(
          child: Stack(
            clipBehavior: .none,
            children: [
              GestureDetector(
                child: TapRegion(
                  groupId: tapRegionGroupId(widget.index),
                  onTapInside: (event) {
                    // setState(() {
                    //   if (!_isActive) {
                    //     _isActive = true;
                    //   }
                    // });
                    BlocProvider.of<ActiveTileIndexBloc>(context)
                        .add(ActiveTileIndexUpdate(widget.index));
                  },
                  onTapOutside: (event) {
                    // setState(() {
                    //   if (_isActive) {
                    //     _isActive = false;
                    //   }
                    // });
                  },
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: _actCol(
                        ColorScheme.of(context).tertiaryContainer,
                        ColorScheme.of(context).secondaryContainer
                          ..withAlpha(200),
                      ),
                      borderRadius: .all(.circular(10)),
                      border: .fromLTRB(
                        bottom: .new(
                          color: ColorScheme.of(context).surfaceContainerHigh,
                        ),
                      ),
                    ),
                    child: SizedBox(
                      width: 1000,
                      child: Row(
                        spacing: 0,
                        mainAxisAlignment: .start,
                        mainAxisSize: .max,
                        children: [
                          _flexible(
                            1,
                            AudioField(
                              widget.textLineDataModel.audioStart,
                              _actCol(
                                ColorScheme.of(context).onTertiaryContainer,
                                ColorScheme.of(context).onSecondaryContainer,
                              ),
                            ),
                          ),
                          _flexible(
                            12,
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              margin: EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                border: .symmetric(
                                  vertical: .new(
                                    color: _actCol(
                                      ColorScheme.of(context).tertiaryFixedDim,
                                      ColorScheme.of(context).secondaryFixedDim,
                                    ),
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: .max,
                                children: [
                                  _flexible(
                                    1,
                                    TextEdit(
                                      widget.textLineDataModel.text,
                                      widget.index,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          _flexible(
                            1,
                            AudioField(
                              widget.textLineDataModel.audioEnd,
                              _actCol(
                                ColorScheme.of(context).onTertiaryContainer,
                                ColorScheme.of(context).onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              if (_isActive)
                Positioned(
                  left: -45,
                  top: -25,
                  child: DeferPointer(
                    paintOnTop: true,
                    link: _link,
                    child: TapRegion(
                      groupId: tapRegionGroupId(widget.index),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: ColorScheme.of(context).tertiaryFixedDim,
                          borderRadius: .all(.circular(5)),
                          border: .all(
                            color: ColorScheme.of(context)
                                .onTertiaryFixedVariant
                                .withAlpha(128),
                            width: 2,
                            style: .solid,
                          ),
                        ),
                        child: IconButton(
                          iconSize: 30,
                          // height: 40,
                          onPressed: () {
                            BlocProvider.of<TextFileBloc>(context)
                                .add(TextFileAddElementAt(widget.index));
                          },
                          icon: Icon(
                            Symbols.switch_access_shortcut_add,
                            fontWeight: .bold,
                            color: ColorScheme.of(context).onTertiaryFixed
                                .withAlpha(200),
                          ),
                        ),
                      ),
                      // ),
                    ),
                  ),
                ),
              if (_isActive)
                Positioned(
                  left: -45,
                  bottom: -25,
                  child: DeferPointer(
                    paintOnTop: true,
                    link: _link,
                    child: TapRegion(
                      groupId: tapRegionGroupId(widget.index),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: ColorScheme.of(context).tertiaryFixedDim,

                          borderRadius: .all(.circular(5)),
                          border: .all(
                            color: ColorScheme.of(context)
                                .onTertiaryFixedVariant
                                .withAlpha(128),
                            width: 2,
                            style: .solid,
                          ),
                        ),
                        child: IconButton(
                          iconSize: 30,
                          // height: 40,
                          onPressed: () {
                            BlocProvider.of<TextFileBloc>(context)
                                .add(TextFileAddElementAt(widget.index + 1));
                          },
                          icon: Transform.flip(
                            flipY: true,
                            child: Icon(
                              Symbols.switch_access_shortcut_add,
                              fontWeight: .bold,
                              color: ColorScheme.of(context).onTertiaryFixed
                                  .withAlpha(180),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (_isActive)
                Positioned(
                  right: -40,
                  top: -2,
                  bottom: -2,
                  child: AnimatedBuilder(
                    animation: _animationRejectDelete,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_animationRejectDelete.value, 0),
                        child: child,
                      );
                    },
                    child: DeferPointer(
                      link: _link,
                      child: Align(
                        alignment: .centerRight,
                        child: TapRegion(
                          groupId: tapRegionGroupId(widget.index),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: ColorScheme.of(context).errorContainer,

                              borderRadius: .all(.circular(5)),
                              border: .all(
                                color: ColorScheme.of(context).onError
                                    .withAlpha(128),
                                width: 2,
                                style: .solid,
                              ),
                            ),
                            child: IconButton(
                              iconSize: 25,
                              // height: 40,
                              onPressed: () {
                                if (widget.textLineDataModel.text
                                    .trim()
                                    .isNotEmpty) {
                                  final tickerFuture =
                                      _controllerAnimationRejectDelete.repeat(
                                        reverse: true,
                                        // period: Duration(microseconds: 400),
                                        count: 4,
                                      );
                                  tickerFuture.then((value) {
                                    _controllerAnimationRejectDelete.reset();
                                    _controllerAnimationRejectDelete.value =
                                        0.5;
                                  });
                                  return;
                                }

                                BlocProvider.of<TextFileBloc>(context)
                                    .add(TextFileDeleteElementAt(widget.index));
                                // setState(() {
                                //   _isActive = false;
                                // });
                                BlocProvider.of<ActiveTileIndexBloc>(context)
                                    .add(ActiveTileIndexUpdate(-1));
                              },
                              icon: Icon(
                                Symbols.backspace_rounded,
                                weight: 700,
                                color: ColorScheme.of(context).onSurface
                                    .withAlpha(180),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AudioField extends StatelessWidget {
  const AudioField(this.number, this.color, {super.key});
  final double number;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .center,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Text(
            number.toStringAsFixed(2),
            style: TextStyle(
              fontSize: (constraints.maxWidth * 0.25).clamp(12, 32),
              color: color,
            ),
          );
        },
      ),
    );
  }
}

class TextEdit extends StatefulWidget {
  TextEdit(this.string, this.index);
  String string;
  int index;

  @override
  State<TextEdit> createState() => _TextEdit();
}

class _TextEdit extends State<TextEdit> {
  late TextEditingController _textEditingController;
  late FocusNode _focusNode;
  bool _isCheckedIn = false;

  @override
  void initState() {
    _textEditingController = TextEditingController(text: widget.string);
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        // print('started editing == ${widget.index}');
        _isCheckedIn = true;
      }
      if (!_focusNode.hasFocus) {
        // print('ready to send to block index=${widget.index}');
        if (_isCheckedIn) {
          _isCheckedIn = false;
          if (_textEditingController.value.text != widget.string) {
            BlocProvider.of<TextFileBloc>(context).add(
              TextFileUpdateTextOfElementAt(
                _textEditingController.value.text,
                widget.index,
              ),
            );
          }
        }
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: ColorScheme.of(context).primaryFixedDim,
      controller: _textEditingController,
      // selectionColor: ColorScheme.of(context).primaryFixed,
      // backgroundCursorColor: ColorScheme.of(context).secondaryFixedDim,
      decoration: InputDecoration(border: InputBorder.none, hintText: null),
      mouseCursor: SystemMouseCursors.text,
      style: DefaultTextStyle.of(context).style.copyWith(fontSize: 22),
      showCursor: true,
      focusNode: _focusNode,
      enableInteractiveSelection: true,
      maxLines: null,
    );
  }
}
