import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/data/model/text_line.dart';

class TextLine extends StatelessWidget {
  TextLineDataModel textLineDataModel;
  TextLine(this.textLineDataModel);

  Widget _flexible(int flexValue, Widget child) =>
      Flexible(flex: flexValue, fit: FlexFit.tight, child: child);

  Widget _verticalDivider(BuildContext context) => Padding(
    padding: .all(3),
    child: Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 10),
          child: VerticalDivider(
            color: Theme.of(context).colorScheme.secondary,
            width: 6,
            thickness: 1,
            radius: .circular(0),
            indent: 0,
            endIndent: 0,
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ColorScheme.of(context).secondaryContainer..withAlpha(200),
        borderRadius: .all(.circular(10)),
        border: .fromLTRB(
          bottom: .new(color: ColorScheme.of(context).surfaceContainerHigh),
        ),
      ),
      child: Row(
        spacing: 0,
        mainAxisAlignment: .start,
        mainAxisSize: .max,
        children: [
          _flexible(1, AudioField(textLineDataModel.audioStart)),
          _flexible(
            12,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              margin: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              decoration: BoxDecoration(
                border: .symmetric(
                  vertical: .new(
                    color: Theme.of(context).colorScheme.secondaryFixedDim,
                  ),
                ),
              ),
              child: Row(
                mainAxisSize: .max,
                children: [_flexible(1, TextField(textLineDataModel.text))],
              ),
            ),
          ),
          _flexible(1, AudioField(textLineDataModel.audioEnd)),
        ],
      ),
    );
  }
}

class AudioField extends StatelessWidget {
  AudioField(this.number, {super.key});
  double number;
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
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          );
        },
      ),
    );
  }
}

class TextField extends StatelessWidget {
  TextField(this.string);
  String string;

  @override
  Widget build(BuildContext context) {
    return Text(
      string,
      style: TextStyle(
        color: Theme.of(context).colorScheme.onSecondaryContainer,
        fontSize: 22,
      ),
    );
  }
}
