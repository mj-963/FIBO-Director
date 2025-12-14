import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';
import '../../../models/structured_prompt.dart';

class LightingControlPanel extends ConsumerStatefulWidget {
  const LightingControlPanel({super.key});

  @override
  ConsumerState<LightingControlPanel> createState() =>
      _LightingControlPanelState();
}

class _LightingControlPanelState extends ConsumerState<LightingControlPanel> {
  late TextEditingController _conditionsController;
  late TextEditingController _directionController;
  late TextEditingController _shadowsController;

  static const _conditionsPresets = [
    'Natural Light',
    'Studio Lighting',
    'Golden Hour',
    'Blue Hour',
    'Cinematic',
    'Dramatic',
    'Soft Diffused',
  ];

  static const _directionPresets = [
    'Front',
    'Side',
    'Back',
    'Top',
    'Bottom',
    'Rim',
    '45-degree',
  ];

  static const _shadowsPresets = [
    'Soft shadows',
    'Hard shadows',
    'Dramatic shadows',
    'Minimal shadows',
    'Long shadows',
  ];

  // Track the last synced lighting to detect API updates
  PromptLighting? _lastSyncedLighting;

  @override
  void initState() {
    super.initState();
    _conditionsController = TextEditingController();
    _directionController = TextEditingController();
    _shadowsController = TextEditingController();
  }

  @override
  void dispose() {
    _conditionsController.dispose();
    _directionController.dispose();
    _shadowsController.dispose();
    super.dispose();
  }

  void _syncFromState(PromptLighting? lighting) {
    // Check if lighting data has changed from API (not from local edits)
    if (lighting == _lastSyncedLighting) return;

    final apiConditions = lighting?.conditions ?? '';
    final apiDirection = lighting?.direction ?? '';
    final apiShadows = lighting?.shadows ?? '';

    // If this is a new lighting object from API response, update controllers
    if (_lastSyncedLighting == null ||
        _lastSyncedLighting?.conditions != lighting?.conditions ||
        _lastSyncedLighting?.direction != lighting?.direction ||
        _lastSyncedLighting?.shadows != lighting?.shadows) {
      // Only update if the text is actually different
      if (_conditionsController.text != apiConditions) {
        _conditionsController.text = apiConditions;
      }
      if (_directionController.text != apiDirection) {
        _directionController.text = apiDirection;
      }
      if (_shadowsController.text != apiShadows) {
        _shadowsController.text = apiShadows;
      }

      _lastSyncedLighting = lighting;
    }
  }

  void _updateLighting() {
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;
    if (currentPrompt != null) {
      final newLighting = PromptLighting(
        conditions: _conditionsController.text.isEmpty
            ? null
            : _conditionsController.text,
        direction: _directionController.text.isEmpty
            ? null
            : _directionController.text,
        shadows:
            _shadowsController.text.isEmpty ? null : _shadowsController.text,
      );
      // Update last synced to prevent sync loop
      _lastSyncedLighting = newLighting;
      final newPrompt = currentPrompt.copyWith(lighting: newLighting);
      ref.read(directorStateProvider.notifier).updateStructuredPrompt(newPrompt);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);
    final lighting = state.structuredPrompt?.lighting;

    // Sync controllers when lighting data changes from API
    _syncFromState(lighting);

    return Column(
      children: [
        // Conditions (Light Source/Type)
        _buildFieldWithChips(
          label: 'LIGHTING CONDITIONS',
          controller: _conditionsController,
          presets: _conditionsPresets,
          hint: 'e.g., Bright studio lighting, warm tones',
        ),
        const SizedBox(height: 16),

        // Direction
        _buildFieldWithChips(
          label: 'LIGHT DIRECTION',
          controller: _directionController,
          presets: _directionPresets,
          hint: 'e.g., Soft light from the left side',
        ),
        const SizedBox(height: 16),

        // Shadows
        _buildFieldWithChips(
          label: 'SHADOWS',
          controller: _shadowsController,
          presets: _shadowsPresets,
          hint: 'e.g., Soft, diffused shadows',
        ),
      ],
    );
  }

  /// Check if text contains a preset keyword (for smart chip selection)
  bool _textMatchesPreset(String text, String preset) {
    final lowerText = text.toLowerCase();
    final lowerPreset = preset.toLowerCase();

    // Exact match
    if (lowerText == lowerPreset) return true;

    // Special cases for shadows
    if (lowerPreset == 'soft shadows') {
      return lowerText.contains('soft') && !lowerText.contains('hard');
    }
    if (lowerPreset == 'hard shadows') {
      return lowerText.contains('hard');
    }
    if (lowerPreset == 'dramatic shadows') {
      return lowerText.contains('dramatic');
    }
    if (lowerPreset == 'minimal shadows') {
      return lowerText.contains('minimal') ||
          lowerText.contains('subtle') ||
          lowerText.contains('no shadow');
    }
    if (lowerPreset == 'long shadows') {
      return lowerText.contains('long');
    }

    // Extract key word from preset
    final keyWord = lowerPreset.split(' ').first.trim();

    // Skip generic keyword matching for shadow presets (already handled)
    if (_shadowsPresets.map((p) => p.toLowerCase()).contains(lowerPreset)) {
      return false;
    }

    // Check if text starts with or contains the key word
    if (lowerText.startsWith(keyWord) ||
        lowerText.contains(' $keyWord') ||
        lowerText.contains('$keyWord ')) {
      return true;
    }

    // Special cases for lighting conditions
    if (lowerPreset == 'golden hour' && lowerText.contains('golden')) {
      return true;
    }
    if (lowerPreset == 'blue hour' && lowerText.contains('blue hour')) {
      return true;
    }
    if (lowerPreset == 'soft diffused' &&
        (lowerText.contains('diffused') || lowerText.contains('soft'))) {
      return true;
    }

    // Special cases for direction
    if (lowerPreset == '45-degree' && lowerText.contains('45')) return true;
    if (lowerPreset == 'rim' && lowerText.contains('rim')) return true;

    return false;
  }

  Widget _buildFieldWithChips({
    required String label,
    required TextEditingController controller,
    required List<String> presets,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: GoogleFonts.inter(
            color: Colors.white54,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),

        // Preset chips
        SizedBox(
          height: 28,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: presets.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (context, index) {
              final preset = presets[index];
              final isSelected = _textMatchesPreset(controller.text, preset);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    controller.text = preset;
                  });
                  _updateLighting();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.cyanAccent.withValues(alpha: 0.2)
                        : Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? Colors.cyanAccent.withValues(alpha: 0.5)
                          : Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Text(
                    preset,
                    style: GoogleFonts.inter(
                      color: isSelected ? Colors.cyanAccent : Colors.white70,
                      fontSize: 11,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),

        // Text input
        TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.cyanAccent.withValues(alpha: 0.5),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
          onChanged: (_) {
            setState(() {}); // Rebuild to update chip selection
            _updateLighting();
          },
        ),
      ],
    );
  }
}
