import 'package:flutter/material.dart';
import 'dart:ui';

class TrackPainter extends CustomPainter {
  final Path path;
  final List<double> driverProgresses;

  TrackPainter({required this.path, required this.driverProgresses});

  @override
  void paint(Canvas canvas, Size size) {
    final paintWhite = Paint()
      ..color = Colors.white
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final paintRed = Paint()
      ..color = Colors.red
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 3);

    canvas.drawPath(path, paintWhite);

    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return;
    final metric = metrics.first;
    final length = metric.length;

    const trailPercentage = 0.08;

    for (double progress in driverProgresses) {
      double endDistance = progress * length;
      double startDistance = (progress - trailPercentage) * length;

      if (startDistance < 0) {
        final path1 = metric.extractPath(length + startDistance, length);
        final path2 = metric.extractPath(0.0, endDistance);
        canvas.drawPath(path1, paintRed);
        canvas.drawPath(path2, paintRed);
      } else {
        final trailPath = metric.extractPath(startDistance, endDistance);
        canvas.drawPath(trailPath, paintRed);
      }

      Tangent? tangent = metric.getTangentForOffset(endDistance);
      if (tangent != null) {
        final dotPaint = Paint()
          ..color = Colors.red
          ..style = PaintingStyle.fill;
        canvas.drawCircle(tangent.position, 6, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant TrackPainter oldDelegate) => true;
}
