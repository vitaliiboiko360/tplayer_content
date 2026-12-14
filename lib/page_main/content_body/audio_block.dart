import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:tplayer_content/page_main/content_body/audio_block.dart';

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
    return 'Open mp3 audio file';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioBloc, AudioBlockState>(
      builder: (BuildContext context, AudioBlockState audioState) {
        return Column(
          children: [
            Row(
              children: [
                Text(_textTitle(audioState.isInitialized, audioState.fileName)),
              ],
            ),
            if (audioState.isInitialized)
              Row(
                children: [
                  SizedBox(
                    width: 800,
                    child: SingleChildScrollView(
                      child: SizedBox(
                        width: 1000,
                        child: Slider(
                          value: _currentSliderPrimaryValue,
                          secondaryTrackValue: _currentSliderSecondaryValue,
                          label: _currentSliderPrimaryValue.round().toString(),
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
        );
      },
    );
  }
}
