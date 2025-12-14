import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logging/logging.dart';
import '../models/structured_prompt.dart';
import '../services/bria_service.dart';
import 'history_provider.dart';

final briaServiceProvider = Provider((ref) => BriaService());

final directorStateProvider = NotifierProvider<DirectorNotifier, DirectorState>(
  DirectorNotifier.new,
);

/// Represents a single exposure bracket for HDR
class ExposureBracket {
  final String imageUrl;
  final double ev; // Exposure value: -2, 0, +2
  final String label;

  ExposureBracket({
    required this.imageUrl,
    required this.ev,
    required this.label,
  });
}

/// HDR processing state
enum HdrState {
  idle,
  generatingBrackets,
  processing,
  complete,
}

class DirectorState {
  final bool isLoading;
  final String? imageUrl;
  final StructuredPrompt? structuredPrompt;
  final StructuredPrompt? originalPrompt; // Track original for change detection
  final int? seed;
  final String? error;

  // HDR state
  final HdrState hdrState;
  final List<ExposureBracket> hdrBrackets;
  final int? hdrBracketsSeed; // Track which seed the brackets were generated for

  DirectorState({
    this.isLoading = false,
    this.imageUrl,
    this.structuredPrompt,
    this.originalPrompt,
    this.seed,
    this.error,
    this.hdrState = HdrState.idle,
    this.hdrBrackets = const [],
    this.hdrBracketsSeed,
  });

  DirectorState copyWith({
    bool? isLoading,
    String? imageUrl,
    StructuredPrompt? structuredPrompt,
    StructuredPrompt? originalPrompt,
    int? seed,
    String? error,
    HdrState? hdrState,
    List<ExposureBracket>? hdrBrackets,
    int? hdrBracketsSeed,
  }) {
    return DirectorState(
      isLoading: isLoading ?? this.isLoading,
      imageUrl: imageUrl ?? this.imageUrl,
      structuredPrompt: structuredPrompt ?? this.structuredPrompt,
      originalPrompt: originalPrompt ?? this.originalPrompt,
      seed: seed ?? this.seed,
      error: error ?? this.error,
      hdrState: hdrState ?? this.hdrState,
      hdrBrackets: hdrBrackets ?? this.hdrBrackets,
      hdrBracketsSeed: hdrBracketsSeed ?? this.hdrBracketsSeed,
    );
  }
}

class DirectorNotifier extends Notifier<DirectorState> {
  final _log = Logger('DirectorNotifier');

  @override
  DirectorState build() {
    return DirectorState();
  }

  Future<void> generateImage(String prompt) async {
    _log.info('Requesting image generation for prompt: $prompt');
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await ref
          .read(briaServiceProvider)
          .generateImage(prompt);
      state = state.copyWith(
        isLoading: false,
        imageUrl: response.imageUrl,
        structuredPrompt: response.structuredPrompt,
        originalPrompt: response.structuredPrompt, // Store as baseline
        seed: response.seed,
      );
      _log.info(
        'State updated with new image: ${response.imageUrl}, seed: ${response.seed}',
      );

      // Save to history
      if (response.imageUrl != null &&
          response.seed != null &&
          response.structuredPrompt != null) {
        ref.read(historyProvider.notifier).addEntry(
              seed: response.seed!,
              imageUrl: response.imageUrl!,
              prompt: prompt,
              structuredPrompt: response.structuredPrompt!,
              isRefinement: false,
            );
      }
    } catch (e) {
      _log.severe('Error generating image', e);
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refineImage(StructuredPrompt prompt) async {
    _log.info('Requesting image refinement with seed: ${state.seed}');
    state = state.copyWith(isLoading: true, error: null);
    try {
      // Detect what changed and generate a descriptive prompt
      final changePrompt = _generateChangePrompt(state.originalPrompt, prompt);

      _log.info('Detected changes: $changePrompt');

      // CRITICAL: Pass both structured_prompt + prompt + seed for incremental changes
      final response = await ref.read(briaServiceProvider).refineImage(
            prompt,
            seed: state.seed,
            changePrompt: changePrompt, // Add text describing changes
          );
      state = state.copyWith(
        isLoading: false,
        imageUrl: response.imageUrl,
        structuredPrompt: response.structuredPrompt,
        originalPrompt: response.structuredPrompt, // Update baseline
        seed: response.seed,
      );
      _log.info('State updated with refined image, seed: ${response.seed}');

      // Save to history
      if (response.imageUrl != null &&
          response.seed != null &&
          response.structuredPrompt != null) {
        ref.read(historyProvider.notifier).addEntry(
              seed: response.seed!,
              imageUrl: response.imageUrl!,
              prompt: changePrompt ?? 'Refined image',
              structuredPrompt: response.structuredPrompt!,
              isRefinement: true,
              changeDescription: changePrompt,
            );
      }
    } catch (e) {
      _log.severe('Error refining image', e);
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Generate a text prompt describing what changed between original and current
  String? _generateChangePrompt(
    StructuredPrompt? original,
    StructuredPrompt current,
  ) {
    if (original == null) return null;

    final changes = <String>[];

    // Detect object changes
    final originalObjects = original.objects ?? [];
    final currentObjects = current.objects ?? [];

    // Detect new objects
    if (currentObjects.length > originalObjects.length) {
      final newObjects = currentObjects.skip(originalObjects.length);
      for (var obj in newObjects) {
        final desc = obj.description ?? 'object';
        final location = obj.location ?? '';
        changes.add('Add $desc${location.isNotEmpty ? ' at $location' : ''}');
      }
    }

    // Detect removed objects - identify which ones were removed
    if (currentObjects.length < originalObjects.length) {
      // Find objects that exist in original but not in current
      for (var i = currentObjects.length; i < originalObjects.length; i++) {
        final removedObj = originalObjects[i];
        final desc = removedObj.description?.split(',').first ?? 'object';
        changes.add('Remove $desc from the scene');
      }
    }

    // Detect modifications to existing objects
    final minCount = currentObjects.length < originalObjects.length
        ? currentObjects.length
        : originalObjects.length;

    for (var i = 0; i < minCount; i++) {
      final origObj = originalObjects[i];
      final currObj = currentObjects[i];
      final objectChanges = _detectObjectChanges(origObj, currObj);
      if (objectChanges.isNotEmpty) {
        final objName = currObj.description?.split(',').first ?? 'object ${i + 1}';
        changes.add('For $objName: ${objectChanges.join(', ')}');
      }
    }

    // Detect lighting changes
    if (current.lighting?.conditions != original.lighting?.conditions &&
        current.lighting?.conditions != null) {
      changes.add('Change lighting to ${current.lighting!.conditions}');
    }
    if (current.lighting?.direction != original.lighting?.direction &&
        current.lighting?.direction != null) {
      changes.add('Change light direction to ${current.lighting!.direction}');
    }
    if (current.lighting?.shadows != original.lighting?.shadows &&
        current.lighting?.shadows != null) {
      changes.add('Change shadows to ${current.lighting!.shadows}');
    }

    // Detect camera changes
    if (current.camera?.angle != original.camera?.angle &&
        current.camera?.angle != null) {
      changes.add('Change camera angle to ${current.camera!.angle}');
    }
    if (current.camera?.focalLength != original.camera?.focalLength &&
        current.camera?.focalLength != null) {
      changes.add('Change focal length to ${current.camera!.focalLength}');
    }
    if (current.camera?.depthOfField != original.camera?.depthOfField &&
        current.camera?.depthOfField != null) {
      changes.add('Change depth of field to ${current.camera!.depthOfField}');
    }
    if (current.camera?.focus != original.camera?.focus &&
        current.camera?.focus != null) {
      changes.add('Change focus to ${current.camera!.focus}');
    }

    // Detect background changes
    if (current.backgroundSetting != original.backgroundSetting &&
        current.backgroundSetting != null) {
      changes.add('Change background to ${current.backgroundSetting}');
    }

    // Detect style changes
    if (current.artisticStyle != original.artisticStyle &&
        current.artisticStyle != null) {
      changes.add('Change style to ${current.artisticStyle}');
    }
    if (current.styleMedium != original.styleMedium &&
        current.styleMedium != null) {
      changes.add('Change medium to ${current.styleMedium}');
    }

    // Detect aesthetics changes
    if (current.aesthetics?.mood != original.aesthetics?.mood &&
        current.aesthetics?.mood != null) {
      changes.add('Change mood to ${current.aesthetics!.mood}');
    }
    if (current.aesthetics?.colorScheme != original.aesthetics?.colorScheme &&
        current.aesthetics?.colorScheme != null) {
      changes.add('Change color scheme to ${current.aesthetics!.colorScheme}');
    }
    if (current.aesthetics?.composition != original.aesthetics?.composition &&
        current.aesthetics?.composition != null) {
      changes.add('Change composition to ${current.aesthetics!.composition}');
    }

    return changes.isEmpty ? null : changes.join('. ');
  }

  /// Detect changes within a single object
  List<String> _detectObjectChanges(PromptObject original, PromptObject current) {
    final changes = <String>[];

    // Description change
    if (current.description != original.description && current.description != null) {
      changes.add('change description to ${current.description}');
    }
    // Expression change
    if (current.expression != original.expression && current.expression != null) {
      changes.add('change expression to ${current.expression}');
    }
    // Pose change
    if (current.pose != original.pose && current.pose != null) {
      changes.add('change pose to ${current.pose}');
    }
    // Gender change
    if (current.gender != original.gender && current.gender != null) {
      changes.add('change gender to ${current.gender}');
    }
    // Action change
    if (current.action != original.action && current.action != null) {
      changes.add('change action to ${current.action}');
    }
    // Location change
    if (current.location != original.location && current.location != null) {
      changes.add('move to ${current.location}');
    }
    // Size change
    if (current.relativeSize != original.relativeSize && current.relativeSize != null) {
      changes.add('change size to ${current.relativeSize}');
    }
    // Orientation change
    if (current.orientation != original.orientation && current.orientation != null) {
      changes.add('change orientation to ${current.orientation}');
    }
    // Shape & Color change
    if (current.shapeAndColor != original.shapeAndColor && current.shapeAndColor != null) {
      changes.add('change shape and color to ${current.shapeAndColor}');
    }
    // Texture change
    if (current.texture != original.texture && current.texture != null) {
      changes.add('change texture to ${current.texture}');
    }
    // Appearance details change
    if (current.appearanceDetails != original.appearanceDetails &&
        current.appearanceDetails != null) {
      changes.add('change appearance to ${current.appearanceDetails}');
    }
    // Age change
    if (current.age != original.age && current.age != null) {
      changes.add('change age to ${current.age} years old');
    }
    // Clothing change
    if (current.clothing != original.clothing && current.clothing != null) {
      changes.add('change clothing to ${current.clothing}');
    }
    // Skin tone change
    if (current.skinTone != original.skinTone && current.skinTone != null) {
      changes.add('change skin tone to ${current.skinTone}');
    }

    return changes;
  }

  void updateStructuredPrompt(StructuredPrompt prompt) {
    _log.fine('Updating structured prompt locally');
    state = state.copyWith(structuredPrompt: prompt);
  }

  /// Load an image from history
  void loadFromHistory({
    required int seed,
    required String imageUrl,
    required StructuredPrompt structuredPrompt,
  }) {
    _log.info('Loading image from history, seed: $seed');
    state = state.copyWith(
      imageUrl: imageUrl,
      seed: seed,
      structuredPrompt: structuredPrompt,
      originalPrompt: structuredPrompt,
      // Reset HDR state when loading new image
      hdrState: HdrState.idle,
    );
  }

  /// Enter HDR mode - shows cached brackets if available for current seed
  void enterHdrMode() {
    if (state.seed == null) {
      _log.warning('Cannot enter HDR mode: no seed available');
      return;
    }

    // Check if we have cached brackets for this seed
    if (state.hdrBrackets.isNotEmpty && state.hdrBracketsSeed == state.seed) {
      _log.info('Using cached HDR brackets for seed: ${state.seed}');
      state = state.copyWith(hdrState: HdrState.complete);
    } else {
      // Need to generate new brackets
      generateHdrBrackets();
    }
  }

  /// Generate HDR bracketed exposures
  /// Creates 3 images with different lighting: underexposed (-2EV), normal (0EV), overexposed (+2EV)
  Future<void> generateHdrBrackets({bool forceRegenerate = false}) async {
    if (state.structuredPrompt == null || state.seed == null) {
      _log.warning('Cannot generate HDR: no image or seed available');
      return;
    }

    // Check cache unless force regenerate
    if (!forceRegenerate &&
        state.hdrBrackets.isNotEmpty &&
        state.hdrBracketsSeed == state.seed) {
      _log.info('Using cached HDR brackets for seed: ${state.seed}');
      state = state.copyWith(hdrState: HdrState.complete);
      return;
    }

    _log.info('Starting HDR bracket generation with seed: ${state.seed}');
    state = state.copyWith(
      hdrState: HdrState.generatingBrackets,
      hdrBrackets: [],
    );

    final brackets = <ExposureBracket>[];
    final basePrompt = state.structuredPrompt!;
    final seed = state.seed!;

    // Define exposure brackets with lighting modifications
    final exposureSettings = [
      {
        'ev': -2.0,
        'label': 'Underexposed (-2 EV)',
        'lighting': 'Dark, underexposed, dim lighting, deep shadows, preserved highlights, low-key lighting',
        'prompt': 'Darker exposure, preserved highlights, deeper shadows',
      },
      {
        'ev': 0.0,
        'label': 'Normal (0 EV)',
        'lighting': basePrompt.lighting?.conditions ?? 'Balanced lighting',
        'prompt': null, // Use original
      },
      {
        'ev': 2.0,
        'label': 'Overexposed (+2 EV)',
        'lighting': 'Bright, overexposed, lifted shadows, bright lighting, high-key lighting, shadow detail recovery',
        'prompt': 'Brighter exposure, lifted shadows, more light',
      },
    ];

    for (var setting in exposureSettings) {
      try {
        _log.info('Generating bracket: ${setting['label']}');

        // Create modified prompt with different lighting
        final modifiedLighting = PromptLighting(
          conditions: setting['lighting'] as String,
          direction: basePrompt.lighting?.direction,
          shadows: setting['ev'] == -2.0
              ? 'Deep, dark shadows with detail'
              : setting['ev'] == 2.0
                  ? 'Soft, minimal shadows, lifted'
                  : basePrompt.lighting?.shadows,
        );

        final modifiedPrompt = basePrompt.copyWith(lighting: modifiedLighting);

        // Generate with same seed for consistency
        final response = await ref.read(briaServiceProvider).refineImage(
              modifiedPrompt,
              seed: seed,
              changePrompt: setting['prompt'] as String?,
            );

        if (response.imageUrl != null) {
          brackets.add(ExposureBracket(
            imageUrl: response.imageUrl!,
            ev: setting['ev'] as double,
            label: setting['label'] as String,
          ));

          // Update state with progress
          state = state.copyWith(hdrBrackets: List.from(brackets));
          _log.info('Bracket ${setting['label']} generated successfully');
        }
      } catch (e) {
        _log.severe('Error generating bracket ${setting['label']}', e);
      }
    }

    if (brackets.length == 3) {
      _log.info('All HDR brackets generated successfully');
      state = state.copyWith(
        hdrState: HdrState.complete,
        hdrBrackets: brackets,
        hdrBracketsSeed: seed, // Cache the seed
      );
    } else {
      _log.warning('HDR generation incomplete: only ${brackets.length}/3 brackets');
      state = state.copyWith(
        hdrState: HdrState.complete,
        hdrBrackets: brackets,
        hdrBracketsSeed: seed, // Still cache even if incomplete
      );
    }
  }

  /// Exit HDR mode (keeps brackets cached)
  void exitHdrMode() {
    state = state.copyWith(hdrState: HdrState.idle);
  }

  /// Reset HDR state and clear cache
  void resetHdr() {
    state = state.copyWith(
      hdrState: HdrState.idle,
      hdrBrackets: [],
      hdrBracketsSeed: null,
    );
  }
}
