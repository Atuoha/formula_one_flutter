import 'package:flutter/material.dart';
import 'dart:ui';
import '../models/driver.dart';
import 'driver_avatar.dart';
import 'track_painter.dart';

class TrackWidget extends StatelessWidget {
  final List<Driver> drivers;
  final double animationValue;
  final Function(Driver) onDriverSelected;
  final int? selectedDriverId;

  const TrackWidget({
    Key? key,
    required this.drivers,
    required this.animationValue,
    required this.onDriverSelected,
    this.selectedDriverId,
  }) : super(key: key);

  Path _getNormalizedPath() {
    final path = Path();
    path.moveTo(0.5, 0.1);
    path.cubicTo(0.7, 0.1, 0.8, 0.3, 0.6, 0.4);
    path.cubicTo(0.4, 0.5, 0.2, 0.4, 0.3, 0.7);
    path.cubicTo(0.4, 0.9, 0.6, 0.9, 0.7, 0.7);
    path.cubicTo(0.8, 0.5, 0.9, 0.6, 0.8, 0.3);
    path.close();
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final path = _getNormalizedPath();

        final matrix = Matrix4.identity();
        matrix.scale(constraints.maxWidth, constraints.maxHeight);
        final scaledPath = path.transform(matrix.storage);

        final pathMetrics = scaledPath.computeMetrics().toList();
        if (pathMetrics.isEmpty) return const SizedBox();
        final metric = pathMetrics.first;
        final trackLength = metric.length;

        List<Widget> avatarWidgets = [];
        List<double> driverPositions = [];

        for (var driver in drivers) {
          double currentProgress = (driver.trackProgress + animationValue) % 1.0;
          driverPositions.add(currentProgress);

          double distance = currentProgress * trackLength;
          Tangent? tangent = metric.getTangentForOffset(distance);

          if (tangent != null) {
            final isSelected = driver.id == selectedDriverId;

            avatarWidgets.add(
              Positioned(
                left: tangent.position.dx - 25,
                top: tangent.position.dy - 35,
                child: GestureDetector(
                  onTap: () => onDriverSelected(driver),
                  child: DriverAvatar(driver: driver, isSelected: isSelected),
                ),
              ),
            );
          }
        }

        // Finish line position
        Tangent? startTangent = metric.getTangentForOffset(0);

        return Stack(
          children: [
            CustomPaint(
              size: Size(constraints.maxWidth, constraints.maxHeight),
              painter: TrackPainter(
                path: scaledPath,
                driverProgresses: driverPositions,
              ),
            ),
            if (startTangent != null)
              Positioned(
                left: startTangent.position.dx - 10,
                top: startTangent.position.dy - 20,
                child: const Icon(
                  Icons.flag,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ...avatarWidgets,
          ],
        );
      },
    );
  }
}
