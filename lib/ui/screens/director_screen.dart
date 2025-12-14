import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'widgets/control_panel.dart';
import 'widgets/preview_panel.dart';

class DirectorScreen extends ConsumerWidget {
  const DirectorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Dark background
      body: Stack(
        children: [
          // Background gradient or subtle pattern could go here
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A1A1A), Color(0xFF0D0D0D)],
                ),
              ),
            ).animate().fadeIn(duration: 800.ms),
          ),
          Row(
            children: [
              // Left Control Panel
              Expanded(
                flex: 4,
                child: GlassmorphicContainer(
                  width: double.infinity,
                  height: double.infinity,
                  borderRadius: 0,
                  blur: 20,
                  alignment: Alignment.center,
                  border: 0,
                  linearGradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFFffffff).withValues(alpha: 0.05),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.01),
                    ],
                    stops: const [0.1, 1],
                  ),
                  borderGradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFFffffff).withValues(alpha: 0.1),
                      const Color((0xFFFFFFFF)).withValues(alpha: 0.05),
                    ],
                  ),
                  child: const ControlPanel(),
                ),
              ),
              // Right Preview Panel
              Expanded(flex: 6, child: const PreviewPanel()),
            ],
          ),
        ],
      ),
    );
  }
}
