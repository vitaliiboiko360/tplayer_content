import 'package:material_ui/material_ui.dart';

class TextLine extends StatelessWidget {
  String _text;
  TextLine(this._text);

  @override
  Widget build(BuildContext context) {
    return Text(_text);
  }
}
