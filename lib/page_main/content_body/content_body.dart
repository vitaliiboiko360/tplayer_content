import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/page_main/content_body/audio_block.dart';
import 'package:tplayer_content/page_main/content_body/lines_block.dart';
import 'package:tplayer_content/state/line_audio.dart';
import 'package:tplayer_content/state/selection_audio.dart';

class ContentBody extends StatelessWidget {
  const ContentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SelectionAudioBloc()),
        BlocProvider(create: (context) => LineAudioBloc()),
      ],
      child: Column(
        mainAxisSize: .min,
        verticalDirection: .up,
        children: [
          Expanded(child: LinesBlock()),
          AudioBlock(),
        ],
      ),
    );
  }
}
