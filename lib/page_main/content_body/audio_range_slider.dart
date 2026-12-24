import 'dart:async';
import 'dart:math';

import 'package:flutter/physics.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:flutter/services.dart';
import 'package:tplayer_content/state/line_audio.dart';
import 'package:tplayer_content/state/selection_audio.dart';
import 'package:flutter/foundation.dart';

const double kAudioBlockHeightFull = 120;
const double kEpsilon = 0.001;

Duration secondsDoubleToDuration(double seconds) {
  return Duration(
    seconds: seconds.truncate(),
    milliseconds: ((seconds - seconds.truncate()) * 1000).truncate(),
  );
}

double roundDouble(double value, [int places = 2]) {
  num mod = pow(10.0, places);
  return ((value * mod).round().toDouble() / mod);
}

class AudioRangeSlider extends StatefulWidget {
  const AudioRangeSlider({super.key});

  @override
  State<StatefulWidget> createState() => _AudioRangeState();
}

const double _kDefaultRangeSliderMaxValue = 60;

class _AudioRangeState extends State<AudioRangeSlider> {
  double _window = 0;
  StreamSubscription<Duration>? _sub;
  String _textTitle(String fileName) => 'Audio file: $fileName';
  VoidCallback? _getOnPressed(BuildContext context, VoidCallback callback) =>
      (BlocProvider.of<AudioBloc>(context, listen: true).state.audioDuration >
          Duration.secondsPerMinute.toDouble())
      ? callback
      : null;

  @override
  void initState() {
    BlocProvider.of<AudioBloc>(context).player.positionStream
        .listen((Duration dur) {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
      child: Row(
        mainAxisSize: .max,
        mainAxisAlignment: .center,
        children: [
          SizedBox(
            width: 1000,
            child: Column(
              mainAxisSize: .max,
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: SliderTheme(
                        data: sliderThemeData(context),
                        child: SelectionRangeSlider(),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Padding(
                        padding: .directional(start: 24),
                        child: Stack(
                          children: [
                            Icon(Icons.start),
                            Positioned(
                              top: 0,
                              left: 0,
                              child: FractionalTranslation(
                                translation: const Offset(-1.0, 0.0),
                                child: Padding(
                                  padding: .directional(end: 2),
                                  child: Text(
                                    BlocProvider.of<SelectionAudioBloc>(
                                      context,
                                      listen: true,
                                    ).state.start.toStringAsFixed(2),
                                    textDirection: .rtl,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacer(flex: 3),
                    Expanded(
                      flex: 2,
                      child: BlocSelector<AudioBloc, AudioBlocState, double>(
                        selector: (state) => state.audioDuration,
                        builder: (context, audioDuration) {
                          return Center(
                            child: Row(
                              mainAxisAlignment: .center,
                              spacing: 3,
                              children: [
                                StreamBuilder(
                                  stream: BlocProvider.of<AudioBloc>(context)
                                      .player
                                      .positionStream,
                                  builder:
                                      (context, AsyncSnapshot<Duration> snap) {
                                        if (snap.hasError ||
                                            snap.connectionState ==
                                                    ConnectionState.waiting &&
                                                !snap.hasData) {
                                          return Text('0.0');
                                        }
                                        return Text(
                                          (snap.data!.inMilliseconds / 1000)
                                              .toStringAsFixed(2),
                                        );
                                      },
                                ),
                                Text(' of '),
                                Text('${audioDuration.toStringAsFixed(2)}'),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Spacer(flex: 3),
                    Expanded(
                      flex: 1,
                      child: Stack(
                        clipBehavior: .none,
                        children: [
                          FractionalTranslation(
                            translation: Offset(2.2, 0.0),
                            child: Icon(Icons.keyboard_tab),
                          ),
                          Positioned(
                            top: 0,
                            left: 0,
                            child: Padding(
                              padding: .directional(start: 80),
                              child:
                                  BlocSelector<
                                    SelectionAudioBloc,
                                    SelectionAudioState,
                                    double
                                  >(
                                    selector: (state) => state.end,
                                    builder: (context, end) => Column(
                                      crossAxisAlignment: .start,
                                      children: [Text(end.toStringAsFixed(2))],
                                    ),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: .directional(top: 20),
                        child: IconButton(
                          onPressed: _getOnPressed(context, () {
                            SelectionAudioState state =
                                BlocProvider.of<SelectionAudioBloc>(context)
                                    .state;
                            double newStart = 0.0;
                            if (nearEqual(state.start, newStart, kEpsilon)) {
                              return;
                            }
                            while (newStart < state.start) {
                              newStart += 30;
                            }
                            newStart = max(0, newStart - 30);
                            double newEnd = newStart + 60;
                            BlocProvider.of<SelectionAudioBloc>(context)
                                .add(SelectionAudioUpdate(newStart, newEnd));
                          }),
                          alignment: .centerRight,
                          icon: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Icon(Icons.fast_rewind_rounded, size: 30),
                              Column(
                                children: [
                                  Text('-30', style: TextStyle(height: 1)),
                                  Text('sec', style: TextStyle(height: 1)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Spacer(flex: 2),
                    Expanded(flex: 4, child: AudioTimeInputField('start')),
                    Spacer(flex: 1),
                    Expanded(
                      flex: 3,
                      child: IconButton(
                        onPressed:
                            BlocProvider.of<AudioBloc>(context)
                                .state
                                .isInitialized
                            ? () async {
                                final audioBloc = BlocProvider.of<AudioBloc>(
                                  context,
                                );
                                if (audioBloc.state.isPlaying) {
                                  audioBloc.add(AudioPause());
                                } else {
                                  final lineAudioBloc =
                                      BlocProvider.of<LineAudioBloc>(context);
                                  final audioStart =
                                      lineAudioBloc.state.audioStart;
                                  final audioEnd = lineAudioBloc.state.audioEnd;
                                  final audioEndDuration =
                                      secondsDoubleToDuration(audioEnd);
                                  await audioBloc.player.seek(
                                    secondsDoubleToDuration(audioStart),
                                  );
                                  if (_sub != null) _sub!.cancel();
                                  _sub = audioBloc.player.positionStream.listen(
                                    (Duration duration) {
                                      if (duration >= audioEndDuration) {
                                        audioBloc.add(AudioPause());
                                      }
                                    },
                                  );
                                  audioBloc.add(AudioPlay());
                                }
                              }
                            : null,
                        icon: Icon(
                          BlocProvider.of<AudioBloc>(context).state.isPlaying
                              ? Symbols.play_pause_rounded
                              : Icons.play_arrow_rounded,
                          size: 50,
                          color:
                              BlocProvider.of<AudioBloc>(context)
                                  .state
                                  .isInitialized
                              ? ColorScheme.of(context).onPrimaryFixed
                              : ThemeData.light().disabledColor,
                        ),
                      ),
                    ),
                    Spacer(flex: 1),
                    Expanded(flex: 4, child: AudioTimeInputField('end')),
                    Spacer(flex: 2),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: .directional(top: 20),
                        child: IconButton(
                          onPressed: _getOnPressed(context, () {
                            final audioDuration = BlocProvider.of<AudioBloc>(
                              context,
                            ).state.audioDuration;
                            SelectionAudioState state =
                                BlocProvider.of<SelectionAudioBloc>(context)
                                    .state;
                            if (nearEqual(state.end, audioDuration, kEpsilon)) {
                              return;
                            }
                            double newEnd = min(state.end + 30, audioDuration);
                            double newStart = newEnd - 60;
                            BlocProvider.of<SelectionAudioBloc>(context)
                                .add(SelectionAudioUpdate(newStart, newEnd));
                          }),
                          alignment: .center,
                          iconSize: 30,
                          icon: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Column(
                                children: [
                                  Text('+30', style: TextStyle(height: 1)),
                                  Text('sec', style: TextStyle(height: 1)),
                                ],
                              ),
                              Icon(Icons.fast_forward_rounded),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AudioTimeInputField extends StatefulWidget {
  const AudioTimeInputField(this.fieldLabel, {super.key});
  final String fieldLabel;
  @override
  State<StatefulWidget> createState() => _AudioTimeInputFieldState();
}

class _AudioTimeInputFieldState extends State<AudioTimeInputField> {
  final TextEditingController _controller = TextEditingController();

  void setValue(double inputNumber) {
    _controller.text = inputNumber.toStringAsFixed(2);
  }

  String _formatValue(double inputValue) => inputValue.toStringAsFixed(2);

  void _updateValue(double newValue) {
    switch (widget.fieldLabel) {
      case 'start':
        BlocProvider.of<LineAudioBloc>(context)
            .add(LineAudioUpdateStart(newValue));
        return;
      case 'end':
        BlocProvider.of<LineAudioBloc>(context)
            .add(LineAudioUpdateEnd(newValue));
        return;
    }
  }

  double _getValue() {
    switch (widget.fieldLabel) {
      case 'start':
        return BlocProvider.of<LineAudioBloc>(context).state.audioStart;
      case 'end':
        return BlocProvider.of<LineAudioBloc>(context).state.audioEnd;
      case String():
        return 0;
    }
  }

  double _getLimit(String label) {
    switch (label) {
      case 'start':
        return BlocProvider.of<SelectionAudioBloc>(context).state.start;
      case 'end':
        return BlocProvider.of<SelectionAudioBloc>(context).state.end;
      case String():
        return 0;
    }
  }

  double _normaliseValue(double inputValue) {
    switch (widget.fieldLabel) {
      case 'start':
        return min(
          inputValue,
          BlocProvider.of<LineAudioBloc>(context).state.audioEnd - 0.01,
        );
      case 'end':
        return max(
          inputValue,
          BlocProvider.of<LineAudioBloc>(context).state.audioStart + 0.01,
        );
      case String():
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<LineAudioBloc, LineAudioState, double>(
      selector: (state) => switch (widget.fieldLabel) {
        'start' => state.audioStart,
        'end' => state.audioEnd,
        String() => 0,
      },
      builder: (context, selectedValue) => Column(
        mainAxisAlignment: .start,
        crossAxisAlignment: .center,
        children: [
          Row(
            mainAxisAlignment: .center,
            mainAxisSize: .min,
            children: [
              Expanded(
                flex: 1,
                child: IconButton(
                  onPressed: () {
                    double currentValue = _getValue();
                    currentValue = max(currentValue - 0.05, _getLimit('start'));
                    currentValue = _normaliseValue(currentValue);
                    _updateValue(currentValue);
                  },
                  icon: Icon(Icons.chevron_left),
                ),
              ),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _controller..text = _formatValue(selectedValue),
                  onChanged: (value) {
                    double currentValue = double.parse(value);
                    currentValue = max(currentValue, _getLimit('start'));
                    currentValue = min(currentValue, _getLimit('end'));
                    currentValue = _normaliseValue(currentValue);
                    _updateValue(currentValue);
                  },
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d{0,3}\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(
                    floatingLabelAlignment: .center,
                    label: Center(child: Text(widget.fieldLabel)),
                  ),
                  textAlign: .center,
                ),
              ),
              Expanded(
                flex: 1,
                child: IconButton(
                  onPressed: () {
                    double currentValue = _getValue();
                    currentValue = min(currentValue + 0.05, _getLimit('end'));
                    currentValue = _normaliseValue(currentValue);
                    _updateValue(currentValue);
                  },
                  icon: Icon(Icons.chevron_right),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

SliderThemeData sliderThemeData(BuildContext context) => SliderThemeData(
  rangeThumbShape: CustomRangeSliderThumbShape(),
  thumbSize: WidgetStateProperty.all(Size(6, 40)),
  thumbColor: ColorScheme.of(context).primary,
  showValueIndicator: .alwaysVisible,
  overlappingShapeStrokeColor: Colors.white,
  disabledThumbColor: Colors.black.withAlpha(0x52 /* 32% opacity */),
);

class CustomRangeSliderThumbShape extends RangeSliderThumbShape {
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(4.0, 44.0);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    bool? isOnTop,
    required SliderThemeData sliderTheme,
    TextDirection? textDirection,
    Thumb? thumb,
    bool? isPressed,
  }) {
    assert(sliderTheme.showValueIndicator != null);
    assert(sliderTheme.overlappingShapeStrokeColor != null);
    assert(sliderTheme.disabledThumbColor != null);
    assert(sliderTheme.thumbColor != null);
    assert(sliderTheme.thumbSize != null);

    final colorTween = ColorTween(
      begin: sliderTheme.disabledThumbColor,
      end: sliderTheme.thumbColor,
    );
    final Color color = colorTween.evaluate(enableAnimation)!;
    final Canvas canvas = context.canvas;

    final Size thumbSize = sliderTheme.thumbSize!.resolve(
      <WidgetState>{},
    )!; // This is resolved in the paint method.
    final rrect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: thumbSize.width,
        height: thumbSize.height,
      ),
      Radius.circular(thumbSize.shortestSide / 2),
    );

    canvas.drawRRect(rrect, Paint()..color = color);
  }
}

class SelectionRangeSlider extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SelectionRangeSliderState();
}

class _SelectionRangeSliderState extends State<SelectionRangeSlider> {
  RangeValues _range = RangeValues(0, _kDefaultRangeSliderMaxValue);

  RangeLabels _getUpdatedLabels(double startOffset) {
    double newStart = roundDouble(_range.start + startOffset);
    double newEnd = roundDouble(_range.end + startOffset);
    BlocProvider.of<LineAudioBloc>(context)
        .add(LineAudioUpdate(newStart, newEnd));
    return RangeLabels(newStart.toStringAsFixed(2), newEnd.toStringAsFixed(2));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LineAudioBloc, LineAudioState>(
      // listenWhen: (prevState, currentState) =>
      //     !nearEqual(prevState.audioStart, currentState.audioStart, kEpsilon) &&
      //     !nearEqual(prevState.audioEnd, currentState.audioEnd, kEpsilon),
      listener: (context, state) {
        setState(() {
          double startOffset = BlocProvider.of<SelectionAudioBloc>(context)
              .state
              .start;
          _range = RangeValues(
            state.audioStart - startOffset,
            state.audioEnd - startOffset,
          );
        });
      },
      child: BlocSelector<SelectionAudioBloc, SelectionAudioState, double>(
        selector: (SelectionAudioState selectionAudioState) {
          return selectionAudioState.start;
        },
        builder: (BuildContext context, double newStart) {
          return RangeSlider(
            key: ValueKey(newStart),
            min: 0,
            max: 60,
            divisions: 6000,
            values: _range,
            labels: _getUpdatedLabels(newStart),
            onChanged: (RangeValues values) {
              setState(() {
                _range = values;
              });
            },
          );
        },
      ),
    );
  }
}
