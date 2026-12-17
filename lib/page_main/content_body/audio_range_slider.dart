import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:flutter/services.dart';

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
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: SliderTheme(
                        data: sliderThemeData(context),
                        child: RangeSlider(
                          min: 0,
                          max: 60,
                          divisions: 6000,
                          values: _range,
                          labels: RangeLabels(
                            _range.start.toStringAsFixed(2),
                            _range.end.toStringAsFixed(2),
                          ),
                          onChanged: (RangeValues values) {
                            setState(() {
                              _range = RangeValues(
                                double.parse(values.start.toStringAsFixed(2)),
                                double.parse(values.end.toStringAsFixed(2)),
                              );
                            });
                          },
                        ),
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
                                  child: Text('000.00', textDirection: .rtl),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacer(flex: 8),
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
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text('999.99'),
                                  Align(
                                    alignment: .center,
                                    child: ConstrainedBox(
                                      constraints: .new(
                                        maxWidth: TextPainter.computeWidth(
                                          text: const TextSpan(
                                            text: '999.99',
                                            style: TextStyle(fontSize: 16),
                                          ),
                                          textDirection: TextDirection.ltr,
                                          textScaler: MediaQuery.textScalerOf(
                                            context,
                                          ), // counts user font scaling
                                        ),
                                      ),
                                      child: Divider(
                                        height: 3,
                                        thickness: 1,
                                        indent: 1,
                                        endIndent: 1,
                                        color: ColorScheme.of(context)
                                            .secondary,
                                      ),
                                    ),
                                  ),
                                  BlocBuilder<AudioBloc, AudioBlockState>(
                                    builder:
                                        (
                                          BuildContext context,
                                          AudioBlockState audioBlocState,
                                        ) => Text(
                                          'total: ${audioBlocState.audioDuration.toStringAsFixed(2)}',
                                        ),
                                  ),
                                ],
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
                          onPressed: () {},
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
                    Spacer(flex: 4),
                    Expanded(flex: 3, child: audioTimeInputField('start')),
                    Expanded(
                      flex: 3,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.play_arrow_rounded, size: 50),
                      ),
                    ),
                    Expanded(flex: 3, child: audioTimeInputField('end')),
                    Spacer(flex: 4),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: .directional(top: 20),
                        child: IconButton(
                          onPressed: () {},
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

Widget audioTimeInputField(String fieldLabel) => Column(
  mainAxisAlignment: .start,
  crossAxisAlignment: .center,
  children: [
    Row(
      mainAxisAlignment: .center,
      mainAxisSize: .min,
      children: [
        Expanded(
          flex: 1,
          child: IconButton(onPressed: () {}, icon: Icon(Icons.chevron_left)),
        ),
        Expanded(
          flex: 1,
          child: TextField(
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d\d')),
            ],
            decoration: InputDecoration(labelText: fieldLabel),
            textAlign: .center,
          ),
        ),
        Expanded(
          flex: 1,
          child: IconButton(onPressed: () {}, icon: Icon(Icons.chevron_right)),
        ),
      ],
    ),
  ],
);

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
