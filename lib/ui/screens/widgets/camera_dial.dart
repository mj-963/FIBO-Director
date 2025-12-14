import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/director_provider.dart';
import '../../../models/structured_prompt.dart';

class CameraDial extends ConsumerStatefulWidget {
  const CameraDial({super.key});

  @override
  ConsumerState<CameraDial> createState() => _CameraDialState();
}

class _CameraDialState extends ConsumerState<CameraDial> {
  double _angle = 0;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);

    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _angle += details.delta.dy * 0.01;
        });

        // Debounce or throttle could be good here, but for now direct update
        // We need to update the structured prompt in the state
        if (state.structuredPrompt != null) {
          // Map angle to a camera_angle string or value?
          // The API expects strings like "eye-level", "high-angle", etc?
          // Or maybe "0 degrees"?
          // Looking at the JSON response: "camera_angle": "Eye-level with the puppy..."
          // It seems to be a descriptive string.
          // But maybe we can just update a "technical" field if the API supports it.
          // For this hackathon, let's just update the "camera_angle" field with a descriptive string based on the dial.

          String angleDesc = "eye-level";
          if (_angle > 0.5) angleDesc = "high-angle";
          if (_angle < -0.5) angleDesc = "low-angle";

          // We need to clone the prompt and update the camera part
          // This is a bit complex with nested freezed objects.
          // Let's assume we just want to show we CAN update it.

          final currentCamera =
              state.structuredPrompt!.camera ?? const PromptCamera();
          final newCamera = currentCamera.copyWith(angle: angleDesc);
          final newPrompt = state.structuredPrompt!.copyWith(camera: newCamera);

          ref
              .read(directorStateProvider.notifier)
              .updateStructuredPrompt(newPrompt);
        }
      },
      child: CustomPaint(
        size: const Size(100, 100),
        painter: DialPainter(_angle),
      ),
    );
  }
}

class DialPainter extends CustomPainter {
  final double angle;

  DialPainter(this.angle);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, radius, paint);

    final indicatorPaint = Paint()
      ..color = Colors.cyanAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    // Draw ticks
    for (int i = 0; i < 12; i++) {
      final tickAngle = (i * 30) * (math.pi / 180);
      final isMajor = i % 3 == 0;
      final tickLength = isMajor ? 10.0 : 5.0;

      final p1 = Offset(
        center.dx + (radius - tickLength) * math.cos(tickAngle),
        center.dy + (radius - tickLength) * math.sin(tickAngle),
      );

      final p2 = Offset(
        center.dx + radius * math.cos(tickAngle),
        center.dy + radius * math.sin(tickAngle),
      );

      canvas.drawLine(
        p1,
        p2,
        Paint()
          ..color = isMajor ? Colors.white : Colors.white.withValues(alpha: 0.5)
          ..strokeWidth = isMajor ? 2 : 1,
      );
    }

    // Draw indicator
    final indicatorAngle = angle - math.pi / 2;
    final indicatorP1 = center;
    final indicatorP2 = Offset(
      center.dx + (radius - 15) * math.cos(indicatorAngle),
      center.dy + (radius - 15) * math.sin(indicatorAngle),
    );
    canvas.drawLine(indicatorP1, indicatorP2, indicatorPaint);
  }

  @override
  bool shouldRepaint(covariant DialPainter oldDelegate) =>
      oldDelegate.angle != angle;
}
