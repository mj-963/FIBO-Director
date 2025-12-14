import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/director_provider.dart';
import '../../../models/structured_prompt.dart';

class LightingPad extends ConsumerStatefulWidget {
  const LightingPad({super.key});

  @override
  ConsumerState<LightingPad> createState() => _LightingPadState();
}

class _LightingPadState extends ConsumerState<LightingPad> {
  Offset _position = const Offset(0, 0);

  String _getLightingDirection(Offset position) {
    if (position.distance < 10) return "Front-lit, balanced";

    final angle = position.direction; // -pi to pi
    // Map angle to 8 directions
    if (angle > -0.39 && angle <= 0.39) return "Side lighting from the Right";
    if (angle > 0.39 && angle <= 1.17) {
      return "Low angle lighting from Bottom-Right";
    }
    if (angle > 1.17 && angle <= 1.96) return "Up-lighting from the Bottom";
    if (angle > 1.96 && angle <= 2.74) {
      return "Low angle lighting from Bottom-Left";
    }
    if (angle > 2.74 || angle <= -2.74) return "Side lighting from the Left";
    if (angle > -2.74 && angle <= -1.96) {
      return "High angle lighting from Top-Left";
    }
    if (angle > -1.96 && angle <= -1.17) return "Overhead / Top-down lighting";
    if (angle > -1.17 && angle <= -0.39) {
      return "High angle lighting from Top-Right";
    }

    return "Custom directional lighting";
  }

  void _updateLighting() {
    final direction = _getLightingDirection(_position);
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;

    if (currentPrompt != null) {
      final currentLighting = currentPrompt.lighting ?? const PromptLighting();
      final newLighting = currentLighting.copyWith(direction: direction);
      final newPrompt = currentPrompt.copyWith(lighting: newLighting);

      ref
          .read(directorStateProvider.notifier)
          .updateStructuredPrompt(newPrompt);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _position += details.delta;
          // Clamp to circle
          if (_position.distance > 50) {
            _position = Offset.fromDirection(_position.direction, 50);
          }
        });
        _updateLighting();
      },
      onPanEnd: (_) {
        // Snap back to center if desired, or stay put.
        // For a "setting" control, staying put usually feels better.
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
              gradient: RadialGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.05),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(
              child: Transform.translate(
                offset: _position,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withValues(alpha: 0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getLightingDirection(_position),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
