import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';

const double kAudioBlockHeightEmpty = 60;
const double kAudioBlockHeightFull = 120;

class AudioBlock extends StatefulWidget {
  const AudioBlock({super.key});

  @override
  State<StatefulWidget> createState() => _AudioBlockState();
}

class _AudioBlockState extends State<AudioBlock> {
  @override
  void initState() {
    // BlocProvider.of<AudioBloc>(
    //   context,
    //   listen: false,
    // ).add(AddAudioSource('', []));
    super.initState();
  }

  double _currentSliderPrimaryValue = 0.2;
  double _currentSliderSecondaryValue = 0.5;

  String _textTitle(bool isInitialized, String fileName) {
    if (isInitialized) {
      return 'Audio file: $fileName';
    }
    return 'Open .mp3 audio file';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioBloc, AudioBlockState>(
      builder: (BuildContext context, AudioBlockState audioState) {
        if (audioState.isError) {
          return errorWidget(context, audioState);
        }

        return SizedBox(
          height: audioState.isInitialized
              ? kAudioBlockHeightFull
              : kAudioBlockHeightEmpty,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Column(
              mainAxisSize: .min,
              mainAxisAlignment: .center,
              children: [
                Row(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
                  children: [
                    Align(
                      child: Text(
                        _textTitle(
                          audioState.isInitialized,
                          audioState.fileName,
                        ),
                        style: TextStyle(
                          fontSize: 18,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                if (audioState.isInitialized)
                  Row(
                    mainAxisSize: .min,
                    children: [
                      SizedBox(
                        width: 800,
                        child: SingleChildScrollView(
                          scrollDirection: .horizontal,
                          child: SizedBox(
                            width: 1000,
                            child: Slider(
                              value: _currentSliderPrimaryValue,
                              secondaryTrackValue: _currentSliderSecondaryValue,
                              label: _currentSliderPrimaryValue
                                  .round()
                                  .toString(),
                              onChanged: (double value) {
                                setState(() {
                                  _currentSliderPrimaryValue = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget errorWidget(
  BuildContext context,
  AudioBlockState audioState,
) => SizedBox(
  height: kAudioBlockHeightEmpty,
  child: DecoratedBox(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
    ),
    child: Column(
      mainAxisSize: .min,
      mainAxisAlignment: .center,
      children: [
        Row(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Align(
              child: Text(
                'File: ${audioState.fileName} Error: ${audioState.errorMessage}',
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  ),
);
