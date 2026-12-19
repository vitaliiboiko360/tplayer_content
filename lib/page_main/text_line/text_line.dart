import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/data/model/text_line.dart';

class TextLine extends StatefulWidget {
  const TextLine(this.textLineDataModel, {super.key});
  final TextLineDataModel textLineDataModel;
  @override
  State<StatefulWidget> createState() => _StateTextLine();
}

class _StateTextLine extends State<TextLine> {
  late bool _isActive;

  @override
  void initState() {
    _isActive = false;
    super.initState();
  }

  Color _actCol(Color fst, Color snd) => _isActive ? fst : snd;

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
        color: _actCol(
          ColorScheme.of(context).tertiaryContainer,
          ColorScheme.of(context).secondaryContainer..withAlpha(200),
        ),
        borderRadius: .all(.circular(10)),
        border: .fromLTRB(
          bottom: .new(color: ColorScheme.of(context).surfaceContainerHigh),
        ),
      ),
      child: GestureDetector(
        child: TapRegion(
          onTapInside: (event) {
            setState(() {
              if (!_isActive) {
                _isActive = true;
              }
            });
          },
          onTapOutside: (event) {
            setState(() {
              if (_isActive) {
                _isActive = false;
              }
            });
          },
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
                  margin: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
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
                      _flexible(1, TextField(widget.textLineDataModel.text)),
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

class TextField extends StatelessWidget {
  TextField(this.string);
  String string;

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: Text(
        string,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSecondaryContainer,
          fontSize: 22,
        ),
      ),
    );
  }
}
