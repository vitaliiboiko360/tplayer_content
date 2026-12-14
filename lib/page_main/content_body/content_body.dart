import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/page_main/content_body/audio_block.dart';
import 'package:tplayer_content/page_main/content_body/lines_block.dart';

class ContentBody extends StatelessWidget {
  const ContentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        AudioBlock(),
        Expanded(child: LinesBlock()),
      ],
    );
  }
}
