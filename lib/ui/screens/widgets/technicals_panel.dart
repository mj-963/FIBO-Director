import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';

class TechnicalsPanel extends ConsumerStatefulWidget {
  const TechnicalsPanel({super.key});

  @override
  ConsumerState<TechnicalsPanel> createState() => _TechnicalsPanelState();
}

class _TechnicalsPanelState extends ConsumerState<TechnicalsPanel> {
  late TextEditingController _contextController;

  // Quality presets
  static const _qualityPresets = [
    'High Quality',
    'Ultra HD',
    'HDR',
    '8K',
    'Professional',
  ];

  // Film character presets
  static const _filmPresets = [
    'Digital',
    'Film Grain',
    '35mm Film',
    'Cinematic',
    'Vintage Film',
  ];

  // Color grading presets
  static const _gradingPresets = [
    'Natural',
    'Cinematic Grade',
    'Teal & Orange',
    'Warm Grade',
    'Cool Grade',
    'Faded',
  ];

  // Effect presets (can select multiple)
  static const _effectPresets = [
    'Lens Flare',
    'Vignette',
    'Bokeh',
    'Motion Blur',
    'Light Leaks',
    'Film Burn',
  ];

  // Track selections
  String? _selectedQuality;
  String? _selectedFilm;
  String? _selectedGrading;
  final Set<String> _selectedEffects = {};

  // Track last synced
  String? _lastContext;

  @override
  void initState() {
    super.initState();
    _contextController = TextEditingController();
  }

  @override
  void dispose() {
    _contextController.dispose();
    super.dispose();
  }

  void _syncFromState(String? context) {
    if (context == _lastContext) return;

    final apiContext = context ?? '';

    if (_lastContext == null || _lastContext != context) {
      if (_contextController.text != apiContext) {
        _contextController.text = apiContext;
      }

      // Parse context to detect selections
      _parseContext(apiContext);

      _lastContext = context;
    }
  }

  void _parseContext(String text) {
    final lowerText = text.toLowerCase();

    // Detect quality
    _selectedQuality = null;
    for (var q in _qualityPresets) {
      if (_matchesText(lowerText, q.toLowerCase())) {
        _selectedQuality = q;
        break;
      }
    }

    // Detect film
    _selectedFilm = null;
    for (var f in _filmPresets) {
      if (_matchesText(lowerText, f.toLowerCase())) {
        _selectedFilm = f;
        break;
      }
    }

    // Detect grading
    _selectedGrading = null;
    for (var g in _gradingPresets) {
      if (_matchesText(lowerText, g.toLowerCase())) {
        _selectedGrading = g;
        break;
      }
    }

    // Detect effects (multiple)
    _selectedEffects.clear();
    for (var e in _effectPresets) {
      if (_matchesText(lowerText, e.toLowerCase())) {
        _selectedEffects.add(e);
      }
    }
  }

  bool _matchesText(String text, String keyword) {
    if (text.contains(keyword)) return true;
    // Handle variations
    if (keyword == 'cinematic grade' && text.contains('cinematic')) return true;
    if (keyword == 'teal & orange' &&
        (text.contains('teal') || text.contains('orange'))) {
      return true;
    }
    if (keyword == '35mm film' && text.contains('35mm')) return true;
    if (keyword == 'film grain' && text.contains('grain')) return true;
    return false;
  }

  void _updateContext() {
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;
    if (currentPrompt != null) {
      final newContext = _contextController.text.isEmpty
          ? null
          : _contextController.text;
      _lastContext = newContext;
      final newPrompt = currentPrompt.copyWith(context: newContext);
      ref
          .read(directorStateProvider.notifier)
          .updateStructuredPrompt(newPrompt);
    }
  }

  void _onQualityTap(String quality) {
    setState(() {
      _selectedQuality = _selectedQuality == quality ? null : quality;
      _rebuildContext();
    });
  }

  void _onFilmTap(String film) {
    setState(() {
      _selectedFilm = _selectedFilm == film ? null : film;
      _rebuildContext();
    });
  }

  void _onGradingTap(String grading) {
    setState(() {
      _selectedGrading = _selectedGrading == grading ? null : grading;
      _rebuildContext();
    });
  }

  void _onEffectTap(String effect) {
    setState(() {
      if (_selectedEffects.contains(effect)) {
        _selectedEffects.remove(effect);
      } else {
        _selectedEffects.add(effect);
      }
      _rebuildContext();
    });
  }

  void _rebuildContext() {
    final parts = <String>[];

    if (_selectedQuality != null) {
      parts.add('$_selectedQuality image');
    }
    if (_selectedFilm != null) {
      parts.add('with $_selectedFilm characteristics');
    }
    if (_selectedGrading != null) {
      parts.add('$_selectedGrading color grading');
    }
    if (_selectedEffects.isNotEmpty) {
      parts.add(_selectedEffects.join(', '));
    }

    _contextController.text = parts.isEmpty ? '' : '${parts.join(', ')}.';
    _updateContext();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);
    final promptContext = state.structuredPrompt?.context;

    _syncFromState(promptContext);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Quality chips
        _buildChipSection(
          label: 'IMAGE QUALITY',
          presets: _qualityPresets,
          selectedValue: _selectedQuality,
          onTap: _onQualityTap,
          multiSelect: false,
        ),
        const SizedBox(height: 12),

        // Film character chips
        _buildChipSection(
          label: 'FILM CHARACTER',
          presets: _filmPresets,
          selectedValue: _selectedFilm,
          onTap: _onFilmTap,
          multiSelect: false,
        ),
        const SizedBox(height: 12),

        // Color grading chips
        _buildChipSection(
          label: 'COLOR GRADING',
          presets: _gradingPresets,
          selectedValue: _selectedGrading,
          onTap: _onGradingTap,
          multiSelect: false,
        ),
        const SizedBox(height: 12),

        // Effects chips (multi-select)
        _buildMultiSelectChipSection(
          label: 'EFFECTS',
          presets: _effectPresets,
          selectedValues: _selectedEffects,
          onTap: _onEffectTap,
        ),
        const SizedBox(height: 16),

        // Context text field
        Text(
          'TECHNICAL CONTEXT',
          style: GoogleFonts.inter(
            color: Colors.white54,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _contextController,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText:
                'e.g., High quality editorial photograph with cinematic color grading...',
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
            contentPadding: const EdgeInsets.all(12),
          ),
          maxLines: 3,
          onChanged: (text) {
            _parseContext(text);
            setState(() {});
            _updateContext();
          },
        ),
      ],
    );
  }

  Widget _buildChipSection({
    required String label,
    required List<String> presets,
    required String? selectedValue,
    required void Function(String) onTap,
    required bool multiSelect,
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
        SizedBox(
          height: 28,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: presets.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (context, index) {
              final preset = presets[index];
              final isSelected = selectedValue == preset;
              return GestureDetector(
                onTap: () => onTap(preset),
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
      ],
    );
  }

  Widget _buildMultiSelectChipSection({
    required String label,
    required List<String> presets,
    required Set<String> selectedValues,
    required void Function(String) onTap,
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
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: presets.map((preset) {
            final isSelected = selectedValues.contains(preset);
            return GestureDetector(
              onTap: () => onTap(preset),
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
          }).toList(),
        ),
      ],
    );
  }
}
