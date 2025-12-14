import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';
import 'camera_control_panel.dart';
import 'lighting_control_panel.dart';
import 'object_inspector.dart';
import 'json_inspector.dart';
import 'collapsible_section.dart';
import 'environment_panel.dart';
import 'style_panel.dart';
import 'technicals_panel.dart';
import 'preset_selector.dart';
import 'history_panel.dart';

class ControlPanel extends ConsumerStatefulWidget {
  const ControlPanel({super.key});

  @override
  ConsumerState<ControlPanel> createState() => _ControlPanelState();
}

class _ControlPanelState extends ConsumerState<ControlPanel> {
  final TextEditingController _promptController = TextEditingController();

  // Track which section is currently expanded (null = none)
  String? _expandedSection;

  void _handleSectionExpansion(String sectionKey, bool isExpanding) {
    setState(() {
      if (isExpanding) {
        // Expand this section, collapse others
        _expandedSection = sectionKey;
      } else {
        // Collapse this section
        _expandedSection = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // History Section top (exempt from accordion - uses its own state)
            const CollapsibleSection(
              title: 'HISTORY',
              icon: Icons.history,
              initiallyExpanded: false,
              child: SizedBox(height: 250, child: HistoryPanel()),
            ),
            const SizedBox(height: 40),

            Text(
              'DIRECTOR CONTROLS',
              style: GoogleFonts.oswald(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _promptController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Describe your scene...',
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                ),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: state.isLoading
                    ? null
                    : () {
                        if (_promptController.text.isNotEmpty) {
                          ref
                              .read(directorStateProvider.notifier)
                              .generateImage(_promptController.text);
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyanAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: state.isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text(
                        'GENERATE SCENE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 24),

            // Preset Selector
            PresetSelector(promptController: _promptController),

            if (state.structuredPrompt != null) ...[
              const SizedBox(height: 32),

              // Subject Section
              CollapsibleSection(
                title: 'SUBJECT',
                icon: Icons.person_outline,
                sectionKey: 'subject',
                isExpanded: _expandedSection == 'subject',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('subject', expanding),
                child: const ObjectInspector(),
              ),
              const SizedBox(height: 16),

              // Camera Section
              CollapsibleSection(
                title: 'CAMERA',
                icon: Icons.camera_alt_outlined,
                sectionKey: 'camera',
                isExpanded: _expandedSection == 'camera',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('camera', expanding),
                child: const Center(child: CameraControlPanel()),
              ),
              const SizedBox(height: 16),

              // Lighting Section
              CollapsibleSection(
                title: 'LIGHTING',
                icon: Icons.light_mode_outlined,
                sectionKey: 'lighting',
                isExpanded: _expandedSection == 'lighting',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('lighting', expanding),
                child: const Center(child: LightingControlPanel()),
              ),
              const SizedBox(height: 16),

              // Environment Section
              CollapsibleSection(
                title: 'ENVIRONMENT',
                icon: Icons.landscape_outlined,
                sectionKey: 'environment',
                isExpanded: _expandedSection == 'environment',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('environment', expanding),
                child: const EnvironmentPanel(),
              ),
              const SizedBox(height: 16),

              // Style Section
              CollapsibleSection(
                title: 'STYLE',
                icon: Icons.palette_outlined,
                sectionKey: 'style',
                isExpanded: _expandedSection == 'style',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('style', expanding),
                child: const StylePanel(),
              ),
              const SizedBox(height: 16),

              // Technicals Section
              CollapsibleSection(
                title: 'TECHNICALS',
                icon: Icons.settings_outlined,
                sectionKey: 'technicals',
                isExpanded: _expandedSection == 'technicals',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('technicals', expanding),
                child: const TechnicalsPanel(),
              ),
              const SizedBox(height: 16),

              // JSON Inspector (Advanced) - also part of accordion
              CollapsibleSection(
                title: 'JSON INSPECTOR',
                icon: Icons.code,
                sectionKey: 'json',
                isExpanded: _expandedSection == 'json',
                onExpansionChanged: (expanding) =>
                    _handleSectionExpansion('json', expanding),
                child: const SizedBox(height: 300, child: JsonInspector()),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: state.isLoading
                      ? null
                      : () {
                          if (state.structuredPrompt != null) {
                            ref
                                .read(directorStateProvider.notifier)
                                .refineImage(state.structuredPrompt!);
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  child: state.isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'REFINE SCENE',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ],
        ),
      ),
    );
  }
}
