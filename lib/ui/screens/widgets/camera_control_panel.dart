import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';
import '../../../models/structured_prompt.dart';

class CameraControlPanel extends ConsumerStatefulWidget {
  const CameraControlPanel({super.key});

  @override
  ConsumerState<CameraControlPanel> createState() => _CameraControlPanelState();
}

class _CameraControlPanelState extends ConsumerState<CameraControlPanel> {
  late TextEditingController _shotTypeController;
  late TextEditingController _focalLengthController;
  late TextEditingController _depthOfFieldController;
  late TextEditingController _focusController;

  static const _shotTypePresets = [
    'Close-up',
    'Medium Shot',
    'Wide Shot',
    'Extreme Close-up',
    'Over-the-Shoulder',
    'POV',
    'Drone Shot',
  ];

  static const _focalLengthPresets = [
    'Wide (24-35mm)',
    'Standard (50mm)',
    'Portrait (85mm)',
    'Telephoto (200mm)',
    'Macro',
  ];

  static const _depthOfFieldPresets = ['Shallow', 'Medium', 'Deep', 'Bokeh'];

  static const _focusPresets = [
    'Sharp on subject',
    'Sharp throughout',
    'Soft focus',
    'Selective focus',
  ];

  // Track the last synced camera to detect API updates
  PromptCamera? _lastSyncedCamera;

  @override
  void initState() {
    super.initState();
    _shotTypeController = TextEditingController();
    _focalLengthController = TextEditingController();
    _depthOfFieldController = TextEditingController();
    _focusController = TextEditingController();
  }

  @override
  void dispose() {
    _shotTypeController.dispose();
    _focalLengthController.dispose();
    _depthOfFieldController.dispose();
    _focusController.dispose();
    super.dispose();
  }

  void _syncFromState(PromptCamera? camera) {
    // Check if camera data has changed from API (not from local edits)
    if (camera == _lastSyncedCamera) return;

    // Only sync if the values are different from what we have
    // This prevents overwriting user edits during local updates
    final apiAngle = camera?.angle ?? '';
    final apiFocal = camera?.focalLength ?? '';
    final apiDof = camera?.depthOfField ?? '';
    final apiFocus = camera?.focus ?? '';

    // If this is a new camera object from API response, update controllers
    if (_lastSyncedCamera == null ||
        _lastSyncedCamera?.angle != camera?.angle ||
        _lastSyncedCamera?.focalLength != camera?.focalLength ||
        _lastSyncedCamera?.depthOfField != camera?.depthOfField ||
        _lastSyncedCamera?.focus != camera?.focus) {

      // Only update if the text is actually different (to preserve cursor position)
      if (_shotTypeController.text != apiAngle) {
        _shotTypeController.text = apiAngle;
      }
      if (_focalLengthController.text != apiFocal) {
        _focalLengthController.text = apiFocal;
      }
      if (_depthOfFieldController.text != apiDof) {
        _depthOfFieldController.text = apiDof;
      }
      if (_focusController.text != apiFocus) {
        _focusController.text = apiFocus;
      }

      _lastSyncedCamera = camera;
    }
  }

  void _updateCamera() {
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;
    if (currentPrompt != null) {
      final newCamera = PromptCamera(
        angle: _shotTypeController.text.isEmpty
            ? null
            : _shotTypeController.text,
        focalLength: _focalLengthController.text.isEmpty
            ? null
            : _focalLengthController.text,
        depthOfField: _depthOfFieldController.text.isEmpty
            ? null
            : _depthOfFieldController.text,
        focus: _focusController.text.isEmpty ? null : _focusController.text,
      );
      // Update last synced to prevent sync loop
      _lastSyncedCamera = newCamera;
      final newPrompt = currentPrompt.copyWith(camera: newCamera);
      ref
          .read(directorStateProvider.notifier)
          .updateStructuredPrompt(newPrompt);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);
    final camera = state.structuredPrompt?.camera;

    // Sync controllers when camera data changes from API
    _syncFromState(camera);

    return Column(
      children: [
        // Shot Type
        _buildFieldWithChips(
          label: 'SHOT TYPE',
          controller: _shotTypeController,
          presets: _shotTypePresets,
          hint: 'e.g., Medium close-up, eye-level angle',
        ),
        const SizedBox(height: 16),

        // Focal Length
        _buildFieldWithChips(
          label: 'FOCAL LENGTH',
          controller: _focalLengthController,
          presets: _focalLengthPresets,
          hint: 'e.g., 85mm portrait lens',
        ),
        const SizedBox(height: 16),

        // Depth of Field
        _buildFieldWithChips(
          label: 'DEPTH OF FIELD',
          controller: _depthOfFieldController,
          presets: _depthOfFieldPresets,
          hint: 'e.g., Shallow with bokeh background',
        ),
        const SizedBox(height: 16),

        // Focus
        _buildFieldWithChips(
          label: 'FOCUS',
          controller: _focusController,
          presets: _focusPresets,
          hint: 'e.g., Sharp focus on subject\'s eyes',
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

    // Special cases for focus - handle these first to avoid false positives
    // since they all start with "sharp"
    if (lowerPreset == 'sharp on subject') {
      return lowerText.contains('subject') &&
             lowerText.contains('sharp') &&
             !lowerText.contains('throughout') &&
             !lowerText.contains('entire');
    }
    if (lowerPreset == 'sharp throughout') {
      return (lowerText.contains('throughout') || lowerText.contains('entire')) &&
             lowerText.contains('sharp');
    }
    if (lowerPreset == 'soft focus') {
      return lowerText.contains('soft');
    }
    if (lowerPreset == 'selective focus') {
      return lowerText.contains('selective');
    }

    // Special cases for focal length
    if (lowerPreset.contains('50mm') && lowerText.contains('50mm')) return true;
    if (lowerPreset.contains('85mm') && lowerText.contains('85mm')) return true;
    if (lowerPreset.contains('200mm') && lowerText.contains('200mm')) return true;
    if (lowerPreset.contains('24-35mm') &&
        (lowerText.contains('24mm') || lowerText.contains('35mm') || lowerText.contains('wide angle'))) {
      return true;
    }

    // Extract key word from preset (e.g., "Wide (24-35mm)" -> "wide")
    final keyWord = lowerPreset.split(' ').first.split('(').first.trim();

    // Skip generic keyword matching for focus presets (already handled above)
    if (_focusPresets.map((p) => p.toLowerCase()).contains(lowerPreset)) {
      return false;
    }

    // Check if text starts with or contains the key word
    if (lowerText.startsWith(keyWord) ||
        lowerText.contains(' $keyWord') ||
        lowerText.contains('$keyWord ')) {
      return true;
    }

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
                  _updateCamera();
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
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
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
            _updateCamera();
          },
        ),
      ],
    );
  }
}
