import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';
import '../../../models/structured_prompt.dart';

class StylePanel extends ConsumerStatefulWidget {
  const StylePanel({super.key});

  @override
  ConsumerState<StylePanel> createState() => _StylePanelState();
}

class _StylePanelState extends ConsumerState<StylePanel> {
  late TextEditingController _artisticStyleController;
  late TextEditingController _mediumController;
  late TextEditingController _moodController;
  late TextEditingController _colorSchemeController;
  late TextEditingController _compositionController;

  // Artistic style presets
  static const _stylePresets = [
    'Realistic',
    'Cinematic',
    'Painterly',
    'Illustration',
    'Abstract',
    'Vintage',
  ];

  // Medium presets
  static const _mediumPresets = [
    'Photograph',
    'Digital Art',
    'Oil Painting',
    'Watercolor',
    '3D Render',
  ];

  // Mood presets
  static const _moodPresets = [
    'Dramatic',
    'Peaceful',
    'Mysterious',
    'Romantic',
    'Energetic',
    'Melancholic',
  ];

  // Color scheme presets
  static const _colorPresets = [
    'Vibrant',
    'Muted',
    'Warm Tones',
    'Cool Tones',
    'Monochrome',
    'Pastel',
  ];

  // Composition presets
  static const _compositionPresets = [
    'Rule of Thirds',
    'Centered',
    'Symmetrical',
    'Leading Lines',
    'Golden Ratio',
  ];

  // Track last synced values
  String? _lastArtisticStyle;
  String? _lastMedium;
  String? _lastMood;
  String? _lastColorScheme;
  String? _lastComposition;

  @override
  void initState() {
    super.initState();
    _artisticStyleController = TextEditingController();
    _mediumController = TextEditingController();
    _moodController = TextEditingController();
    _colorSchemeController = TextEditingController();
    _compositionController = TextEditingController();
  }

  @override
  void dispose() {
    _artisticStyleController.dispose();
    _mediumController.dispose();
    _moodController.dispose();
    _colorSchemeController.dispose();
    _compositionController.dispose();
    super.dispose();
  }

  void _syncFromState(StructuredPrompt? prompt) {
    if (prompt == null) return;

    final apiStyle = prompt.artisticStyle ?? '';
    final apiMedium = prompt.styleMedium ?? '';
    final apiMood = prompt.aesthetics?.mood ?? '';
    final apiColor = prompt.aesthetics?.colorScheme ?? '';
    final apiComp = prompt.aesthetics?.composition ?? '';

    // Check if any values changed from API
    if (_lastArtisticStyle != prompt.artisticStyle ||
        _lastMedium != prompt.styleMedium ||
        _lastMood != prompt.aesthetics?.mood ||
        _lastColorScheme != prompt.aesthetics?.colorScheme ||
        _lastComposition != prompt.aesthetics?.composition) {
      if (_artisticStyleController.text != apiStyle) {
        _artisticStyleController.text = apiStyle;
      }
      if (_mediumController.text != apiMedium) {
        _mediumController.text = apiMedium;
      }
      if (_moodController.text != apiMood) {
        _moodController.text = apiMood;
      }
      if (_colorSchemeController.text != apiColor) {
        _colorSchemeController.text = apiColor;
      }
      if (_compositionController.text != apiComp) {
        _compositionController.text = apiComp;
      }

      _lastArtisticStyle = prompt.artisticStyle;
      _lastMedium = prompt.styleMedium;
      _lastMood = prompt.aesthetics?.mood;
      _lastColorScheme = prompt.aesthetics?.colorScheme;
      _lastComposition = prompt.aesthetics?.composition;
    }
  }

  void _updateStyle() {
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;
    if (currentPrompt != null) {
      final newAesthetics = PromptAesthetics(
        mood: _moodController.text.isEmpty ? null : _moodController.text,
        colorScheme: _colorSchemeController.text.isEmpty
            ? null
            : _colorSchemeController.text,
        composition: _compositionController.text.isEmpty
            ? null
            : _compositionController.text,
      );

      final newPrompt = currentPrompt.copyWith(
        artisticStyle: _artisticStyleController.text.isEmpty
            ? null
            : _artisticStyleController.text,
        styleMedium:
            _mediumController.text.isEmpty ? null : _mediumController.text,
        aesthetics: newAesthetics,
      );

      // Update last synced
      _lastArtisticStyle = newPrompt.artisticStyle;
      _lastMedium = newPrompt.styleMedium;
      _lastMood = newAesthetics.mood;
      _lastColorScheme = newAesthetics.colorScheme;
      _lastComposition = newAesthetics.composition;

      ref.read(directorStateProvider.notifier).updateStructuredPrompt(newPrompt);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);
    final prompt = state.structuredPrompt;

    _syncFromState(prompt);

    return Column(
      children: [
        // Artistic Style
        _buildFieldWithChips(
          label: 'ARTISTIC STYLE',
          controller: _artisticStyleController,
          presets: _stylePresets,
          hint: 'e.g., Realistic, hyperrealistic, cinematic',
        ),
        const SizedBox(height: 16),

        // Medium
        _buildFieldWithChips(
          label: 'MEDIUM',
          controller: _mediumController,
          presets: _mediumPresets,
          hint: 'e.g., Photograph, digital photography',
        ),
        const SizedBox(height: 16),

        // Mood/Atmosphere
        _buildFieldWithChips(
          label: 'MOOD / ATMOSPHERE',
          controller: _moodController,
          presets: _moodPresets,
          hint: 'e.g., Serene, peaceful, intimate',
        ),
        const SizedBox(height: 16),

        // Color Scheme
        _buildFieldWithChips(
          label: 'COLOR SCHEME',
          controller: _colorSchemeController,
          presets: _colorPresets,
          hint: 'e.g., Warm and neutral tones with subtle accents',
        ),
        const SizedBox(height: 16),

        // Composition
        _buildFieldWithChips(
          label: 'COMPOSITION',
          controller: _compositionController,
          presets: _compositionPresets,
          hint: 'e.g., Rule of thirds, portrait composition',
        ),
      ],
    );
  }

  bool _textMatchesPreset(String text, String preset) {
    final lowerText = text.toLowerCase();
    final lowerPreset = preset.toLowerCase();

    if (lowerText == lowerPreset) return true;
    if (lowerText.contains(lowerPreset)) return true;

    // Special cases
    if (lowerPreset == 'peaceful' &&
        (lowerText.contains('serene') || lowerText.contains('calm'))) {
      return true;
    }
    if (lowerPreset == 'warm tones' && lowerText.contains('warm')) return true;
    if (lowerPreset == 'cool tones' && lowerText.contains('cool')) return true;
    if (lowerPreset == 'rule of thirds' && lowerText.contains('thirds')) {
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
                  _updateStyle();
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
            setState(() {});
            _updateStyle();
          },
        ),
      ],
    );
  }
}
