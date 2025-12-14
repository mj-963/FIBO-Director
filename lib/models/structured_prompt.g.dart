// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'structured_prompt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StructuredPrompt _$StructuredPromptFromJson(Map<String, dynamic> json) =>
    _StructuredPrompt(
      shortDescription: json['short_description'] as String?,
      objects: (json['objects'] as List<dynamic>?)
          ?.map((e) => PromptObject.fromJson(e as Map<String, dynamic>))
          .toList(),
      backgroundSetting: json['background_setting'] as String?,
      lighting: json['lighting'] == null
          ? null
          : PromptLighting.fromJson(json['lighting'] as Map<String, dynamic>),
      aesthetics: json['aesthetics'] == null
          ? null
          : PromptAesthetics.fromJson(
              json['aesthetics'] as Map<String, dynamic>,
            ),
      camera: json['photographic_characteristics'] == null
          ? null
          : PromptCamera.fromJson(
              json['photographic_characteristics'] as Map<String, dynamic>,
            ),
      styleMedium: json['style_medium'] as String?,
      context: json['context'] as String?,
      artisticStyle: json['artistic_style'] as String?,
    );

Map<String, dynamic> _$StructuredPromptToJson(_StructuredPrompt instance) =>
    <String, dynamic>{
      'short_description': ?instance.shortDescription,
      'objects': ?instance.objects?.map((e) => e.toJson()).toList(),
      'background_setting': ?instance.backgroundSetting,
      'lighting': ?instance.lighting?.toJson(),
      'aesthetics': ?instance.aesthetics?.toJson(),
      'photographic_characteristics': ?instance.camera?.toJson(),
      'style_medium': ?instance.styleMedium,
      'context': ?instance.context,
      'artistic_style': ?instance.artisticStyle,
    };

_PromptObject _$PromptObjectFromJson(Map<String, dynamic> json) =>
    _PromptObject(
      description: json['description'] as String?,
      location: json['location'] as String?,
      relationship: json['relationship'] as String?,
      relativeSize: json['relative_size'] as String?,
      shapeAndColor: json['shape_and_color'] as String?,
      texture: json['texture'] as String?,
      appearanceDetails: json['appearance_details'] as String?,
      pose: json['pose'] as String?,
      expression: json['expression'] as String?,
      action: json['action'] as String?,
      gender: json['gender'] as String?,
      orientation: json['orientation'] as String?,
      age: (json['age'] as num?)?.toInt(),
      clothing: json['clothing'] as String?,
      skinTone: json['skin_tone_and_texture'] as String?,
    );

Map<String, dynamic> _$PromptObjectToJson(_PromptObject instance) =>
    <String, dynamic>{
      'description': ?instance.description,
      'location': ?instance.location,
      'relationship': ?instance.relationship,
      'relative_size': ?instance.relativeSize,
      'shape_and_color': ?instance.shapeAndColor,
      'texture': ?instance.texture,
      'appearance_details': ?instance.appearanceDetails,
      'pose': ?instance.pose,
      'expression': ?instance.expression,
      'action': ?instance.action,
      'gender': ?instance.gender,
      'orientation': ?instance.orientation,
      'age': ?instance.age,
      'clothing': ?instance.clothing,
      'skin_tone_and_texture': ?instance.skinTone,
    };

_PromptLighting _$PromptLightingFromJson(Map<String, dynamic> json) =>
    _PromptLighting(
      conditions: json['conditions'] as String?,
      direction: json['direction'] as String?,
      shadows: json['shadows'] as String?,
    );

Map<String, dynamic> _$PromptLightingToJson(_PromptLighting instance) =>
    <String, dynamic>{
      'conditions': ?instance.conditions,
      'direction': ?instance.direction,
      'shadows': ?instance.shadows,
    };

_PromptAesthetics _$PromptAestheticsFromJson(Map<String, dynamic> json) =>
    _PromptAesthetics(
      composition: json['composition'] as String?,
      colorScheme: json['color_scheme'] as String?,
      mood: json['mood_atmosphere'] as String?,
    );

Map<String, dynamic> _$PromptAestheticsToJson(_PromptAesthetics instance) =>
    <String, dynamic>{
      'composition': ?instance.composition,
      'color_scheme': ?instance.colorScheme,
      'mood_atmosphere': ?instance.mood,
    };

_PromptCamera _$PromptCameraFromJson(Map<String, dynamic> json) =>
    _PromptCamera(
      angle: json['camera_angle'] as String?,
      focalLength: json['lens_focal_length'] as String?,
      depthOfField: json['depth_of_field'] as String?,
      focus: json['focus'] as String?,
    );

Map<String, dynamic> _$PromptCameraToJson(_PromptCamera instance) =>
    <String, dynamic>{
      'camera_angle': ?instance.angle,
      'lens_focal_length': ?instance.focalLength,
      'depth_of_field': ?instance.depthOfField,
      'focus': ?instance.focus,
    };
