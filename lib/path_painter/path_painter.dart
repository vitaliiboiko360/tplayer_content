import 'package:material_ui/material_ui.dart';
import 'package:path_drawing/path_drawing.dart';

class PathPainter extends CustomPainter {
  PathPainter({required this.svgPath, required this.color}) {
    path = parseSvgPathData(svgPath);
  }

  final String svgPath;
  final Color color;
  late Path path;

  @override
  bool shouldRepaint(PathPainter oldDelegate) =>
      oldDelegate.path != path || oldDelegate.color != color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 6, size.height / 6);
    canvas.scale(1.1, 1.1);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool hitTest(Offset position) => path.contains(position);
}
