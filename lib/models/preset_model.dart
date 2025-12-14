import 'structured_prompt.dart';

class DirectorPreset {
  final String name;
  final String description;
  final String icon;
  final StructuredPrompt Function() buildPrompt;

  const DirectorPreset({
    required this.name,
    required this.description,
    required this.icon,
    required this.buildPrompt,
  });
}

// Predefined presets
class PresetLibrary {
  static final List<DirectorPreset> all = [
    // Portrait Presets
    DirectorPreset(
      name: 'Studio Portrait',
      description: 'Professional studio portrait with clean background',
      icon: '👤',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A professional studio portrait with clean lighting and simple background',
        backgroundSetting: 'Studio - White Backdrop, Minimalist',
        camera: PromptCamera(
          angle: 'Eye-level',
          focalLength: 'Portrait (50-85mm)',
          depthOfField: 'Shallow',
          focus: 'Sharp focus on subject',
        ),
        lighting: PromptLighting(
          conditions: 'Studio Lighting, Bright, Soft',
          direction: 'Front-lit with subtle side lighting',
          shadows: 'Soft shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Centered',
          colorScheme: 'Neutral',
          mood: 'Calm',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Realistic',
        context: 'Professional studio portrait photograph',
      ),
    ),

    DirectorPreset(
      name: 'Dramatic Portrait',
      description: 'Moody, cinematic portrait with dramatic lighting',
      icon: '🎭',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A dramatic, cinematic portrait with strong side lighting and dark background',
        backgroundSetting: 'Studio - Black Backdrop, Heavily Blurred',
        camera: PromptCamera(
          angle: 'Low Angle',
          focalLength: 'Portrait (50-85mm)',
          depthOfField: 'Shallow',
          focus: 'Sharp focus on subject',
        ),
        lighting: PromptLighting(
          conditions: 'Cinematic, Dim, Low-key',
          direction: 'Side-lit from left',
          shadows: 'Hard shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Rule of Thirds',
          colorScheme: 'Desaturated',
          mood: 'Dramatic',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Cinematic',
        context: 'Cinematic dramatic portrait with HDR tonemapped, Film Grain',
      ),
    ),

    // Product Presets
    DirectorPreset(
      name: 'Clean Product Shot',
      description: 'Professional product photography with white background',
      icon: '📦',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A clean, professional product shot on white background with even lighting',
        backgroundSetting: 'Studio - White Backdrop, Minimalist',
        camera: PromptCamera(
          angle: 'Eye-level',
          focalLength: 'Standard (35-50mm)',
          depthOfField: 'Deep',
          focus: 'Sharp focus throughout',
        ),
        lighting: PromptLighting(
          conditions: 'Studio Lighting, Bright, Balanced',
          direction: 'Front-lit with soft diffused light',
          shadows: 'Soft, subtle',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Centered',
          colorScheme: 'Vibrant',
          mood: 'Bright/Cheerful',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Realistic',
        context: 'High quality commercial product photography, Ultra Sharp, Clean',
      ),
    ),

    // Landscape Presets
    DirectorPreset(
      name: 'Golden Hour Landscape',
      description: 'Warm, beautiful landscape during golden hour',
      icon: '🌅',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A stunning landscape bathed in warm golden hour light with long shadows',
        backgroundSetting:
            'Outdoor - Nature, Detailed, Clear Sky, Summer. A beautiful natural landscape with rolling hills and scattered trees',
        camera: PromptCamera(
          angle: 'Eye-level',
          focalLength: 'Wide Angle (24-35mm)',
          depthOfField: 'Deep',
          focus: 'Sharp focus throughout',
        ),
        lighting: PromptLighting(
          conditions: 'Golden Hour, Warm (2700K-3500K), High-key',
          direction: 'Side-lit from setting sun',
          shadows: 'Long shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Rule of Thirds',
          colorScheme: 'Warm Tones',
          mood: 'Peaceful/Serene',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Photorealistic',
        context: 'Ultra High Quality landscape photography, HDR',
      ),
    ),

    DirectorPreset(
      name: 'Moody Landscape',
      description: 'Atmospheric, moody landscape with fog and muted colors',
      icon: '🌫️',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A moody, atmospheric landscape shrouded in fog with muted colors',
        backgroundSetting:
            'Outdoor - Forest, Heavily Blurred, Foggy/Misty, Fall/Autumn. A mysterious forest with dense fog weaving through the trees',
        camera: PromptCamera(
          angle: 'Low Angle',
          focalLength: 'Wide Angle (24-35mm)',
          depthOfField: 'Medium',
          focus: 'Sharp focus on subject',
        ),
        lighting: PromptLighting(
          conditions: 'Overcast, Cool (5500K-7000K), Low-key',
          direction: 'Diffused ambient light',
          shadows: 'No shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Leading Lines',
          colorScheme: 'Muted',
          mood: 'Mysterious',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Cinematic',
        context: 'High quality cinematic landscape, Film Grain, Desaturated',
      ),
    ),

    // Cinematic Presets
    DirectorPreset(
      name: 'Action Scene',
      description: 'Dynamic action scene with teal & orange grading',
      icon: '💥',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A dynamic action scene with dramatic lighting and motion',
        backgroundSetting:
            'Outdoor - Urban, Softly blurred, Night. A modern city street at night with neon lights',
        camera: PromptCamera(
          angle: 'Dutch Angle',
          focalLength: 'Wide Angle (24-35mm)',
          depthOfField: 'Medium',
          focus: 'Sharp focus on subject',
        ),
        lighting: PromptLighting(
          conditions: 'Neon Lights, Dramatic Lighting, High-key',
          direction: 'Backlit with colored lights',
          shadows: 'Hard shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Diagonal',
          colorScheme: 'Complementary',
          mood: 'Energetic',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Cinematic',
        context:
            'Cinematic action scene, Teal & Orange color grading, High Contrast, Motion Blur',
      ),
    ),

    DirectorPreset(
      name: 'Intimate Drama',
      description: 'Close-up dramatic moment with soft lighting',
      icon: '🎬',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'An intimate, emotional close-up with soft, warm lighting',
        backgroundSetting: 'Indoor - Residential, Heavily Blurred, Evening',
        camera: PromptCamera(
          angle: 'Close-up',
          focalLength: 'Portrait (50-85mm)',
          depthOfField: 'Bokeh',
          focus: 'Selective focus',
        ),
        lighting: PromptLighting(
          conditions: 'Natural Light, Warm (2700K-3500K), Dim',
          direction: 'Side-lit from window',
          shadows: 'Soft shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Tight Crop',
          colorScheme: 'Warm Tones',
          mood: 'Melancholic',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Cinematic',
        context: 'Cinematic intimate drama, Film Grain, Warm Grade, Vignette',
      ),
    ),

    // Artistic Presets
    DirectorPreset(
      name: 'Vintage Film',
      description: 'Retro aesthetic with faded colors and film grain',
      icon: '📷',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'A vintage-style photograph with faded colors and nostalgic feel',
        backgroundSetting: 'Outdoor - Urban, Standard, Timeless',
        camera: PromptCamera(
          angle: 'Eye-level',
          focalLength: 'Standard (35-50mm)',
          depthOfField: 'Medium',
          focus: 'Soft focus',
        ),
        lighting: PromptLighting(
          conditions: 'Natural Light, Warm (2700K-3500K)',
          direction: 'Natural ambient light',
          shadows: 'Soft shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Centered',
          colorScheme: 'Pastel',
          mood: 'Nostalgic',
        ),
        styleMedium: 'Film Photography',
        artisticStyle: 'Vintage',
        context: 'Vintage Film, 35mm Film, Faded color grading, Film Grain, Vignette',
      ),
    ),

    DirectorPreset(
      name: 'High Fashion',
      description: 'Editorial fashion photography with dramatic styling',
      icon: '👗',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'High fashion editorial photograph with dramatic composition and styling',
        backgroundSetting: 'Studio - Colored Backdrop, Minimalist',
        camera: PromptCamera(
          angle: 'High Angle',
          focalLength: 'Telephoto (85-200mm)',
          depthOfField: 'Shallow',
          focus: 'Sharp focus on subject',
        ),
        lighting: PromptLighting(
          conditions: 'Studio Lighting, Dramatic Lighting, Balanced',
          direction: 'Rim Lighting with backlight',
          shadows: 'Dramatic shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Asymmetric',
          colorScheme: 'Vibrant',
          mood: 'Elegant/Sophisticated',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Hyperrealistic',
        context: 'High fashion editorial photography, Ultra High Quality, Ultra Sharp, Clean',
      ),
    ),

    // Nature & Wildlife
    DirectorPreset(
      name: 'Wildlife Close-up',
      description: 'Detailed wildlife photography with natural lighting',
      icon: '🦁',
      buildPrompt: () => const StructuredPrompt(
        shortDescription:
            'An intimate wildlife close-up showcasing natural details',
        backgroundSetting:
            'Outdoor - Nature, Heavily Blurred, Clear Sky, Spring',
        camera: PromptCamera(
          angle: 'Eye-level',
          focalLength: 'Super Telephoto (200mm+)',
          depthOfField: 'Bokeh',
          focus: 'Sharp focus on subject',
        ),
        lighting: PromptLighting(
          conditions: 'Natural Light, Soft, Balanced',
          direction: 'Natural ambient light',
          shadows: 'Soft shadows',
        ),
        aesthetics: PromptAesthetics(
          composition: 'Rule of Thirds',
          colorScheme: 'Earth Tones',
          mood: 'Calm',
        ),
        styleMedium: 'Photograph',
        artisticStyle: 'Photorealistic',
        context: 'Wildlife photography, Ultra Sharp, High Quality',
      ),
    ),
  ];

  static DirectorPreset? findByName(String name) {
    try {
      return all.firstWhere((preset) => preset.name == name);
    } catch (e) {
      return null;
    }
  }
}
