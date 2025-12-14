import 'package:fibo_director/models/structured_prompt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/preset_model.dart';
import '../../../providers/director_provider.dart';

class PresetSelector extends ConsumerWidget {
  final TextEditingController? promptController;

  const PresetSelector({super.key, this.promptController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.cyanAccent, size: 16),
            const SizedBox(width: 8),
            Text(
              'QUICK PRESETS',
              style: GoogleFonts.oswald(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: PresetLibrary.all.length,
            itemBuilder: (context, index) {
              final preset = PresetLibrary.all[index];
              return _buildPresetCard(context, ref, preset);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPresetCard(
    BuildContext context,
    WidgetRef ref,
    DirectorPreset preset,
  ) {
    return GestureDetector(
      onTap: () => _loadPreset(context, ref, preset, promptController),
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withValues(alpha: 0.08),
              Colors.white.withValues(alpha: 0.03),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.cyanAccent.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(preset.icon, style: const TextStyle(fontSize: 20)),
                const Spacer(),
                Icon(
                  Icons.play_arrow,
                  color: Colors.cyanAccent.withValues(alpha: 0.7),
                  size: 16,
                ),
              ],
            ),
            const Spacer(),
            Text(
              preset.name,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              preset.description,
              style: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 9,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  void _loadPreset(
    BuildContext context,
    WidgetRef ref,
    DirectorPreset preset,
    TextEditingController? promptController,
  ) {
    final currentPrompt = ref.read(directorStateProvider).structuredPrompt;

    // If no structured prompt exists yet, just fill the text field
    if (currentPrompt == null && promptController != null) {
      // Generate a descriptive prompt from the preset
      final presetPrompt = preset.buildPrompt();
      final generatedText = _generatePromptFromStructured(presetPrompt);
      promptController.text = generatedText;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${preset.name} prompt loaded! Click "Generate Scene" to create.',
            style: GoogleFonts.inter(),
          ),
          backgroundColor: Colors.green[700],
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // If structured prompt exists, show merge dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Row(
          children: [
            Text(preset.icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                preset.name,
                style: GoogleFonts.oswald(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              preset.description,
              style: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.blue, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Applies ${preset.name.toLowerCase()} style to your current scene',
                      style: GoogleFonts.inter(
                        color: Colors.blue,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final presetPrompt = preset.buildPrompt();
              final finalPrompt = _mergePresetWithCurrent(
                currentPrompt!,
                presetPrompt,
              );

              ref
                  .read(directorStateProvider.notifier)
                  .updateStructuredPrompt(finalPrompt);
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${preset.name} style applied! Click "Refine Scene" to see changes.',
                    style: GoogleFonts.inter(),
                  ),
                  backgroundColor: Colors.green[700],
                  duration: const Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.cyanAccent,
              foregroundColor: Colors.black,
            ),
            child: const Text('Apply Style'),
          ),
        ],
      ),
    );
  }

  /// Generates a natural language prompt from structured prompt
  String _generatePromptFromStructured(StructuredPrompt structured) {
    final parts = <String>[];

    // Add short description if available
    if (structured.shortDescription != null) {
      parts.add(structured.shortDescription!);
    }

    // Add style info
    if (structured.styleMedium != null || structured.artisticStyle != null) {
      final style = [
        structured.styleMedium,
        structured.artisticStyle,
      ].where((s) => s != null).join(', ');
      if (style.isNotEmpty) parts.add(style);
    }

    // Add lighting info
    if (structured.lighting?.conditions != null) {
      parts.add('${structured.lighting!.conditions} lighting');
    }

    // Add background
    if (structured.backgroundSetting != null) {
      parts.add(structured.backgroundSetting!);
    }

    return parts.isEmpty ? 'Professional scene setup' : parts.join(', ');
  }

  /// Merges preset style settings with current scene content
  StructuredPrompt _mergePresetWithCurrent(
    StructuredPrompt current,
    StructuredPrompt preset,
  ) {
    return current.copyWith(
      // Keep current objects (subjects)
      objects: current.objects,
      // Keep or update description intelligently
      shortDescription: current.shortDescription,
      // Apply preset style settings
      backgroundSetting: preset.backgroundSetting,
      camera: preset.camera,
      lighting: preset.lighting,
      aesthetics: preset.aesthetics,
      styleMedium: preset.styleMedium,
      artisticStyle: preset.artisticStyle,
      context: preset.context,
    );
  }
}
