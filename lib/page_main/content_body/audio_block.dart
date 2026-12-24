import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:tplayer_content/page_main/content_body/audio_range_slider.dart';

const double kAudioBlockHeightEmpty = 158;

class AudioBlock extends StatefulWidget {
  const AudioBlock({super.key});

  @override
  State<StatefulWidget> createState() => _AudioBlockState();
}

class _AudioBlockState extends State<AudioBlock> {
  @override
  void initState() {
    super.initState();
  }

  final String _textTitle = 'Open .mp3 audio file';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioBloc, AudioBlocState>(
      builder: (BuildContext context, AudioBlocState audioState) {
        if (audioState.isError) {
          return errorWidget(context, audioState);
        }

        if ( /* true || */ audioState.isInitialized) {
          return AudioRangeSlider();
        }

        return SizedBox(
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
                        _textTitle,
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
      },
    );
  }
}

Widget errorWidget(BuildContext context, AudioBlocState audioState) => SizedBox(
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
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: ColorScheme.of(context).errorContainer,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'File: ',
                          style: TextStyle(
                            fontSize: 16,
                            color: ColorScheme.of(context).onErrorContainer,
                          ),
                        ),
                        Text(
                          audioState.fileName,
                          style: .new(
                            fontSize: 18,
                            color: ColorScheme.of(context).onSurface,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text('Error: '),
                        Text(
                          audioState.errorMessage,
                          style: .new(
                            fontSize: 18,
                            color: ColorScheme.of(context).onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  ),
);
