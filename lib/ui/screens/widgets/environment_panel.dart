import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/director_provider.dart';

class EnvironmentPanel extends ConsumerStatefulWidget {
  const EnvironmentPanel({super.key});

  @override
  ConsumerState<EnvironmentPanel> createState() => _EnvironmentPanelState();
}

class _EnvironmentPanelState extends ConsumerState<EnvironmentPanel> {
  late TextEditingController _backgroundController;

  // Setting type presets with natural descriptions
  static const Map<String, String> _settingPresets = {
    'Studio': 'A professional studio setting with a clean backdrop',
    'Indoor': 'An indoor setting with ambient interior lighting',
    'Outdoor': 'An outdoor setting with natural surroundings',
    'Nature': 'A natural environment with lush greenery',
    'Urban': 'An urban cityscape with buildings and streets',
    'Beach': 'A beach setting with sand and ocean waves',
    'Forest': 'A forest setting surrounded by trees',
    'Mountain': 'A mountain landscape with scenic views',
  };

  // Time of day presets
  static const Map<String, String> _timePresets = {
    'Morning': 'soft morning light',
    'Midday': 'bright midday sunlight',
    'Golden Hour': 'warm golden hour lighting',
    'Dusk': 'atmospheric dusk lighting',
    'Night': 'nighttime ambiance',
  };

  // Weather presets
  static const Map<String, String> _weatherPresets = {
    'Clear': 'clear skies',
    'Cloudy': 'overcast cloudy sky',
    'Rainy': 'rainy weather with wet surfaces',
    'Foggy': 'misty foggy atmosphere',
    'Snowy': 'snowy winter conditions',
  };

  // Track selections
  String? _selectedSetting;
  String? _selectedTime;
  String? _selectedWeather;

  // Track the last synced background to detect API updates
  String? _lastSyncedBackground;

  @override
  void initState() {
    super.initState();
    _backgroundController = TextEditingController();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  void _syncFromState(String? background) {
    if (background == _lastSyncedBackground) return;

    final apiBackground = background ?? '';

    if (_lastSyncedBackground == null || _lastSyncedBackground != background) {
      if (_backgroundController.text != apiBackground) {
        _backgroundController.text = apiBackground;
      }

      // Parse the background to detect selections
      _parseBackground(apiBackground);

      _lastSyncedBackground = background;
    }
  }

  void _parseBackground(String text) {
    final lowerText = text.toLowerCase();

    // Detect setting
    _selectedSetting = null;
    for (var setting in _settingPresets.keys) {
      if (_matchesSetting(lowerText, setting.toLowerCase())) {
        _selectedSetting = setting;
        break;
      }
    }

    // Detect time
    _selectedTime = null;
    for (var time in _timePresets.keys) {
      if (_matchesTime(lowerText, time.toLowerCase())) {
        _selectedTime = time;
        break;
      }
    }

    // Detect weather
    _selectedWeather = null;
    for (var weather in _weatherPresets.keys) {
      if (_matchesWeather(lowerText, weather.toLowerCase())) {
        _selectedWeather = weather;
        break;
      }
    }
  }

  bool _matchesSetting(String text, String setting) {
    if (text.contains(setting)) return true;
    // Special mappings
    if (setting == 'nature' &&
        (text.contains('forest') ||
            text.contains('mountain') ||
            text.contains('garden') ||
            text.contains('lake') ||
            text.contains('meadow'))) {
      return true;
    }
    if (setting == 'urban' &&
        (text.contains('city') ||
            text.contains('street') ||
            text.contains('building') ||
            text.contains('downtown'))) {
      return true;
    }
    if (setting == 'indoor' &&
        (text.contains('room') ||
            text.contains('interior') ||
            text.contains('inside'))) {
      return true;
    }
    if (setting == 'beach' &&
        (text.contains('ocean') ||
            text.contains('coast') ||
            text.contains('sea'))) {
      return true;
    }
    return false;
  }

  bool _matchesTime(String text, String time) {
    if (text.contains(time)) return true;
    if (time == 'golden hour' &&
        (text.contains('golden') || text.contains('sunset'))) {
      return true;
    }
    if (time == 'dusk' && text.contains('twilight')) return true;
    if (time == 'morning' && text.contains('sunrise')) return true;
    return false;
  }

  bool _matchesWeather(String text, String weather) {
    if (text.contains(weather)) return true;
    if (weather == 'foggy' && text.contains('mist')) return true;
    if (weather == 'rainy' && text.contains('rain')) return true;
    if (weather == 'snowy' && text.contains('snow')) return true;
    return false;
  }

  void _updateBackground() {
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;
    if (currentPrompt != null) {
      final newBackground = _backgroundController.text.isEmpty
          ? null
          : _backgroundController.text;
      _lastSyncedBackground = newBackground;
      final newPrompt = currentPrompt.copyWith(
        backgroundSetting: newBackground,
      );
      ref
          .read(directorStateProvider.notifier)
          .updateStructuredPrompt(newPrompt);
    }
  }

  void _onSettingTap(String setting) {
    setState(() {
      if (_selectedSetting == setting) {
        _selectedSetting = null;
      } else {
        _selectedSetting = setting;
      }
      _rebuildDescription();
    });
  }

  void _onTimeTap(String time) {
    setState(() {
      if (_selectedTime == time) {
        _selectedTime = null;
      } else {
        _selectedTime = time;
      }
      _rebuildDescription();
    });
  }

  void _onWeatherTap(String weather) {
    setState(() {
      if (_selectedWeather == weather) {
        _selectedWeather = null;
      } else {
        _selectedWeather = weather;
      }
      _rebuildDescription();
    });
  }

  void _rebuildDescription() {
    final parts = <String>[];

    // Add setting description
    if (_selectedSetting != null) {
      parts.add(_settingPresets[_selectedSetting]!);
    }

    // Add time description
    if (_selectedTime != null) {
      if (parts.isEmpty) {
        parts.add('A scene with ${_timePresets[_selectedTime]}');
      } else {
        parts.add('with ${_timePresets[_selectedTime]}');
      }
    }

    // Add weather description
    if (_selectedWeather != null) {
      if (parts.isEmpty) {
        parts.add('A scene with ${_weatherPresets[_selectedWeather]}');
      } else {
        parts.add('and ${_weatherPresets[_selectedWeather]}');
      }
    }

    _backgroundController.text = parts.isEmpty ? '' : '${parts.join(', ')}.';
    _updateBackground();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(directorStateProvider);
    final background = state.structuredPrompt?.backgroundSetting;

    _syncFromState(background);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Setting type chips
        _buildChipSection(
          label: 'SETTING',
          presets: _settingPresets.keys.toList(),
          selectedValue: _selectedSetting,
          onTap: _onSettingTap,
        ),
        const SizedBox(height: 12),

        // Time of day chips
        _buildChipSection(
          label: 'TIME OF DAY',
          presets: _timePresets.keys.toList(),
          selectedValue: _selectedTime,
          onTap: _onTimeTap,
        ),
        const SizedBox(height: 12),

        // Weather chips
        _buildChipSection(
          label: 'WEATHER',
          presets: _weatherPresets.keys.toList(),
          selectedValue: _selectedWeather,
          onTap: _onWeatherTap,
        ),
        const SizedBox(height: 16),

        // Main background description field
        Text(
          'BACKGROUND DESCRIPTION',
          style: GoogleFonts.inter(
            color: Colors.white54,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _backgroundController,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText:
                'Describe the environment, or use chips above to build one...',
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
          maxLines: 4,
          onChanged: (text) {
            // Re-parse to update chip highlights
            _parseBackground(text);
            setState(() {});
            _updateBackground();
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
}
