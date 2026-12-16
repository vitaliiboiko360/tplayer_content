import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';

const double kAudioBlockHeightFull = 120;

class AudioRangeSlider extends StatefulWidget {
  const AudioRangeSlider({super.key});

  @override
  State<StatefulWidget> createState() => _AudioRangeState();
}

const double _max = 60;

class _AudioRangeState extends State<AudioRangeSlider> {
  double _window = 0;
  RangeValues _range = RangeValues(0, _max);

  String _textTitle(String fileName) => 'Audio file: $fileName';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioBloc, AudioBlockState>(
      builder: (BuildContext context, AudioBlockState audioState) {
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
                child: Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: Column(
                        mainAxisSize: .max,
                        mainAxisAlignment: .center,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                flex: 1,
                                child: SliderTheme(
                                  data: sliderThemeData(context),
                                  child: RangeSlider(
                                    min: 0,
                                    max: 60,
                                    values: _range,
                                    labels: RangeLabels(
                                      _range.start.round().toString(),
                                      _range.end.round().toString(),
                                    ),
                                    onChanged: (RangeValues values) {
                                      setState(() {
                                        _range = values;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            spacing: 15,
                            children: [
                              Spacer(flex: 7),
                              Flexible(
                                flex: 2,
                                child: IconButton(
                                  onPressed: () {},
                                  alignment: .centerRight,
                                  icon: Row(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Icon(Icons.fast_rewind_rounded, size: 30),
                                      Column(
                                        children: [
                                          Text(
                                            '-30',
                                            style: TextStyle(height: 1),
                                          ),
                                          Text(
                                            'sec',
                                            style: TextStyle(height: 1),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Flexible(
                                flex: 2,
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.play_arrow_rounded,
                                    size: 50,
                                  ),
                                ),
                              ),
                              Flexible(
                                flex: 2,
                                child: IconButton(
                                  onPressed: () {},
                                  alignment: .center,
                                  iconSize: 30,
                                  icon: Row(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Column(
                                        children: [
                                          Text(
                                            '+30',
                                            style: TextStyle(height: 1),
                                          ),
                                          Text(
                                            'sec',
                                            style: TextStyle(height: 1),
                                          ),
                                        ],
                                      ),
                                      Icon(Icons.fast_forward_rounded),
                                    ],
                                  ),
                                ),
                              ),
                              Spacer(flex: 7),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

SliderThemeData sliderThemeData(BuildContext context) => SliderThemeData(
  rangeThumbShape: HandleRangeSliderThumbShape(),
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
