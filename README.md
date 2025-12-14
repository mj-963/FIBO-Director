<p align="center">
  <img src="assets/fibo_logo.png" alt="FIBO Director" width="400">
</p>

<h3 align="center">Professional Visual Direction for Bria FIBO</h3>

<p align="center">
  <strong>Category: Best Controllability</strong><br>
  Demonstrating FIBO's controllability through an intuitive professional interface with preset chips, text inputs, and automatic change detection for every parameter.
</p>

---

## Overview

FIBO Director transforms AI image generation from guesswork into precise visual direction. Every FIBO parameter—camera, lighting, environment, style—becomes a visual control you can adjust and instantly refine.

The key innovation: **Seed + Structured JSON + Prompt** working together. When you modify any parameter, FIBO Director automatically detects what changed and generates a descriptive prompt, enabling true incremental refinement while maintaining image consistency.

<p align="center">
  <img src="assets/flutter_03.png" alt="FIBO Director Interface" width="100%">
</p>

## Features

### Structured Parameter Controls

Each control section provides preset chips for quick selection plus text fields for custom values:

- **Camera** - Shot type (Close-up, Wide, POV...), Focal length (24mm to 200mm), Depth of field, Focus
- **Lighting** - Conditions (Natural, Studio, Golden Hour...), Direction (Front, Side, Rim...), Shadows
- **Environment** - Setting (Studio, Outdoor, Urban...), Time of day, Weather conditions
- **Style** - Artistic style, Medium (Photo, Digital Art, Oil Painting...), Mood, Color scheme, Composition
- **Subject** - Object properties, pose, expression, clothing, appearance details

### Automatic Change Detection

When you modify parameters and click "Refine", FIBO Director:
1. Compares current state to the original
2. Generates a natural language description of changes ("Change lighting to Golden Hour. Change focal length to 85mm portrait lens.")
3. Sends `seed` + `structured_json` + `prompt` to FIBO API
4. Result: Consistent base image with your specific modifications applied

### HDR Multi-Exposure Bracketing

Generate exposure brackets from any image for professional HDR workflows:
- **Underexposed (-2 EV)** - Deep shadows, preserved highlights
- **Normal (0 EV)** - Base exposure
- **Overexposed (+2 EV)** - Lifted shadows, bright lighting

All brackets share the same seed for consistent composition. Download individual brackets or all three for external HDR processing.

### History & Comparison

- **Persistent history** - Stored locally using Hive (survives browser refresh)
- **Organized by seed** - All refinements of an image grouped together
- **Quick restore** - Click any history item to restore full state
- **Before/After comparison** - Compare any two images side-by-side
- **Download** - Save any image directly

<p align="center">
  <img src="assets/flutter_02.png" alt="FIBO Director Compare Mode" width="100%">
</p>

### JSON Inspector

View and understand the raw structured prompt JSON. See exactly what parameters FIBO receives for complete transparency.

## How It Demonstrates FIBO Controllability

| FIBO Parameter | FIBO Director Control |
|----------------|----------------------|
| `photographic_characteristics.camera_angle` | Camera panel: Shot type chips + text |
| `photographic_characteristics.lens_focal_length` | Camera panel: Focal length chips + text |
| `photographic_characteristics.depth_of_field` | Camera panel: DoF chips + text |
| `lighting.conditions` | Lighting panel: Conditions chips + text |
| `lighting.direction` | Lighting panel: Direction chips + text |
| `lighting.shadows` | Lighting panel: Shadows chips + text |
| `background_setting` | Environment panel: Setting + time + weather chips |
| `artistic_style` | Style panel: Artistic style chips + text |
| `style_medium` | Style panel: Medium chips + text |
| `aesthetics.mood_atmosphere` | Style panel: Mood chips + text |
| `aesthetics.color_scheme` | Style panel: Color scheme chips + text |
| `aesthetics.composition` | Style panel: Composition chips + text |
| `objects[].description/pose/expression/...` | Subject panel: Object editor dialog |

## Getting Started

### Prerequisites
- Flutter SDK 3.10+
- Bria API token ([Get one here](https://docs.bria.ai))

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/mj-963/fibo_director.git
   cd fibo_director
   ```

2. **Create environment file**
   ```bash
   echo '{"BRIA_API_TOKEN": "your-api-token-here"}' > env.json
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the application**
   ```bash
   flutter run -d chrome --dart-define-from-file=env.json
   ```

### Building for Production
```bash
flutter build web --dart-define-from-file=env.json
```

## Architecture

```
lib/
├── main.dart                     # App entry, Hive init
├── models/
│   ├── structured_prompt.dart    # FIBO JSON schema (Freezed)
│   ├── generation_response.dart  # API response
│   └── history_entry.dart        # Local storage model
├── providers/
│   ├── director_provider.dart    # Main state, change detection, HDR
│   └── history_provider.dart     # History state
├── services/
│   ├── bria_service.dart         # FIBO API integration
│   └── history_service.dart      # Hive persistence
└── ui/screens/
    ├── director_screen.dart      # Main layout
    └── widgets/
        ├── control_panel.dart    # Director pane container
        ├── preview_panel.dart    # Preview + tools
        ├── camera_control_panel.dart
        ├── lighting_control_panel.dart
        ├── environment_panel.dart
        ├── style_panel.dart
        ├── object_inspector.dart
        ├── hdr_panel.dart
        ├── history_panel.dart
        └── json_inspector.dart
```

## Technology Stack

- **Framework**: Flutter (Web)
- **State Management**: Riverpod
- **Data Classes**: Freezed + JSON Serializable
- **Local Storage**: Hive (IndexedDB on web)
- **HTTP Client**: Dio
- **API**: Bria FIBO Text-to-Image

## Links

- **Bria FIBO API**: [docs.bria.ai](https://docs.bria.ai)
- **Bria GitHub**: [github.com/bria-ai](https://github.com/bria-ai)
- **Hugging Face Models**: [huggingface.co/briaai](https://huggingface.co/briaai)

## License

MIT License
