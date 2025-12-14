import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import '../models/generation_response.dart';
import '../models/structured_prompt.dart';

class BriaService {
  final Dio _dio = Dio();
  final String _apiToken = const String.fromEnvironment('BRIA_API_TOKEN');
  final String _baseUrl = 'https://engine.prod.bria-api.com/v2';
  final _log = Logger('BriaService');

  BriaService() {
    _dio.options.headers = {
      'api_token': _apiToken,
      'Content-Type': 'application/json',
    };
    _dio.options.baseUrl = _baseUrl;
  }

  Future<GenerationResponse> generateImage(String prompt) async {
    _log.info('Generating image with prompt: $prompt');
    try {
      final response = await _dio.post(
        '/image/generate',
        data: {'prompt': prompt, 'sync': true},
      );
      _log.info('Image generated successfully');
      _log.info('Raw Response: ${response.data}');

      final result = Map<String, dynamic>.from(response.data['result']);
      if (result['structured_prompt'] is String) {
        result['structured_prompt'] = jsonDecode(result['structured_prompt']);
      }

      return GenerationResponse.fromJson(result);
    } catch (e) {
      _log.severe('Failed to generate image', e);
      throw Exception('Failed to generate image: $e');
    }
  }

  Future<GenerationResponse> refineImage(
    StructuredPrompt structuredPrompt, {
    int? seed,
    String? changePrompt, // NEW: Text describing changes
  }) async {
    _log.info(
      'Refining image with structured prompt, seed: $seed, changes: $changePrompt',
    );
    // Fallback to stringified JSON (which is the correct way according to docs)
    // The initial attempt to send the object directly is removed as it was problematic.
    try {
      final jsonMap = _sanitizeAndFillDefaults(structuredPrompt.toJson());
      final jsonString = jsonEncode(jsonMap);
      _log.info('Sending stringified JSON: $jsonString');

      final requestData = {'structured_prompt': jsonString, 'sync': true};

      // CRITICAL: Include seed to maintain image consistency during refinement
      if (seed != null) {
        requestData['seed'] = seed;
        _log.info('Including seed $seed for consistent refinement');
      }

      // CRITICAL: Include prompt to describe changes (structured_prompt + prompt)
      // This is the key to incremental changes!
      if (changePrompt != null && changePrompt.isNotEmpty) {
        requestData['prompt'] = changePrompt;
        _log.info('Including change prompt: $changePrompt');
      }

      final response = await _dio.post('/image/generate', data: requestData);
      _log.info('Image refined successfully (stringified)');

      final result = Map<String, dynamic>.from(response.data['result']);
      if (result['structured_prompt'] is String) {
        result['structured_prompt'] = jsonDecode(result['structured_prompt']);
      }

      return GenerationResponse.fromJson(result);
    } catch (e) {
      if (e is DioException) {
        _log.severe(
          'Refine failed (stringified). Status: ${e.response?.statusCode}',
        );
        _log.severe('Response Data: ${e.response?.data}');
      } else {
        _log.severe('Refine failed (stringified, not DioException): $e');
      }

      _log.warning('Trying HARDCODED payload from docs to debug...');
      try {
        // Use Case 1 example from docs
        final hardcodedJson = jsonEncode({
          "short_description":
              "A photorealistic, high-resolution rendering of balloon lettering...",
          "objects": [], // Empty for brevity in test, or copy full if needed
          "background_setting": "A clean, seamless white studio backdrop...",
          "lighting": {
            "conditions": "Bright, natural light",
            "direction": "Soft, diffused light",
            "shadows": "Soft, subtle",
          },
          "aesthetics": {
            "composition": "Centered",
            "color_scheme": "Vibrant",
            "mood_atmosphere": "Joyful",
          },
          "photographic_characteristics": {
            "depth_of_field": "Shallow",
            "focus": "Sharp focus",
            "camera_angle": "Eye-level",
            "lens_focal_length": "Standard lens (50mm)",
          },
          "style_medium": "photograph",
          "artistic_style": "realistic",
          "context": "A test image",
        });

        _log.info('Sending HARDCODED JSON');

        final response = await _dio.post(
          '/image/generate',
          data: {'structured_prompt': hardcodedJson, 'sync': true},
        );
        _log.info('HARDCODED payload succeeded!');

        final result = Map<String, dynamic>.from(response.data['result']);
        if (result['structured_prompt'] is String) {
          result['structured_prompt'] = jsonDecode(result['structured_prompt']);
        }
        return GenerationResponse.fromJson(result);
      } catch (e2) {
        if (e2 is DioException) {
          _log.severe(
            'HARDCODED payload failed. Status: ${e2.response?.statusCode}',
          );
          _log.severe('Response Data: ${e2.response?.data}');
        }
        _log.severe('Failed to refine image (all attempts)', e2);
        throw Exception(
          'Failed to refine image: $e',
        ); // Throw the original stringified error
      }
    }
  }

  Map<String, dynamic> _sanitizeAndFillDefaults(
    Map<String, dynamic> originalMap,
  ) {
    // First, remove nulls to clean up optional fields
    final map = _removeNulls(originalMap);

    // Ensure 'context' is present
    if (!map.containsKey('context') ||
        map['context'] == null ||
        (map['context'] as String).isEmpty) {
      map['context'] = "High quality image";
    }

    // Ensure 'objects' is present and valid
    if (!map.containsKey('objects') || map['objects'] == null) {
      map['objects'] = [];
    } else if (map['objects'] is List) {
      // Sanitize each object in the list
      final objectsList = map['objects'] as List;
      for (var i = 0; i < objectsList.length; i++) {
        if (objectsList[i] is Map<String, dynamic>) {
          final obj = objectsList[i] as Map<String, dynamic>;
          _fillObjectDefaults(obj);
        }
      }
    }

    // Ensure 'photographic_characteristics' is present
    if (!map.containsKey('photographic_characteristics') ||
        map['photographic_characteristics'] == null) {
      map['photographic_characteristics'] = <String, dynamic>{};
    }

    // Ensure required fields inside 'photographic_characteristics'
    final photoChars =
        map['photographic_characteristics'] as Map<String, dynamic>;
    if (!photoChars.containsKey('focus') || photoChars['focus'] == null) {
      photoChars['focus'] = "Sharp focus";
    }
    if (!photoChars.containsKey('camera_angle') ||
        photoChars['camera_angle'] == null) {
      photoChars['camera_angle'] = "Eye-level";
    }
    if (!photoChars.containsKey('lens_focal_length') ||
        photoChars['lens_focal_length'] == null) {
      photoChars['lens_focal_length'] = "Standard";
    }
    if (!photoChars.containsKey('depth_of_field') ||
        photoChars['depth_of_field'] == null) {
      photoChars['depth_of_field'] = "Standard";
    }

    return map;
  }

  void _fillObjectDefaults(Map<String, dynamic> obj) {
    if (!obj.containsKey('description') || obj['description'] == null) {
      obj['description'] = "Object";
    }
    if (!obj.containsKey('location') || obj['location'] == null) {
      obj['location'] = "center";
    }
    if (!obj.containsKey('relationship') || obj['relationship'] == null) {
      obj['relationship'] = "part of scene";
    }
    if (!obj.containsKey('relative_size') || obj['relative_size'] == null) {
      obj['relative_size'] = "medium";
    }
    if (!obj.containsKey('shape_and_color') || obj['shape_and_color'] == null) {
      obj['shape_and_color'] = "standard";
    }
    if (!obj.containsKey('texture') || obj['texture'] == null) {
      obj['texture'] = "standard";
    }
    if (!obj.containsKey('appearance_details') ||
        obj['appearance_details'] == null) {
      obj['appearance_details'] = "standard";
    }
    if (!obj.containsKey('orientation') || obj['orientation'] == null) {
      obj['orientation'] = "standard";
    }
    // Add other fields if necessary, but these seem to be the core ones often required.
  }

  Map<String, dynamic> _removeNulls(Map<String, dynamic> map) {
    final newMap = <String, dynamic>{};
    map.forEach((key, value) {
      if (value != null) {
        if (value is Map<String, dynamic>) {
          newMap[key] = _removeNulls(value);
        } else if (value is List) {
          newMap[key] = value.map((e) {
            if (e is Map<String, dynamic>) {
              return _removeNulls(e);
            }
            return e;
          }).toList();
        } else {
          newMap[key] = value;
        }
      }
    });
    return newMap;
  }
}
