// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'structured_prompt.freezed.dart';
part 'structured_prompt.g.dart';

@freezed
abstract class StructuredPrompt with _$StructuredPrompt {
  @JsonSerializable(explicitToJson: true, includeIfNull: false)
  const factory StructuredPrompt({
    @JsonKey(name: 'short_description') String? shortDescription,
    List<PromptObject>? objects,
    @JsonKey(name: 'background_setting') String? backgroundSetting,
    PromptLighting? lighting,
    PromptAesthetics? aesthetics,
    @JsonKey(name: 'photographic_characteristics') PromptCamera? camera,
    @JsonKey(name: 'style_medium') String? styleMedium,
    String? context,
    @JsonKey(name: 'artistic_style') String? artisticStyle,
  }) = _StructuredPrompt;

  factory StructuredPrompt.fromJson(Map<String, dynamic> json) =>
      _$StructuredPromptFromJson(json);
}

@freezed
abstract class PromptObject with _$PromptObject {
  @JsonSerializable(includeIfNull: false)
  const factory PromptObject({
    String? description,
    String? location,
    String? relationship,
    @JsonKey(name: 'relative_size') String? relativeSize,
    @JsonKey(name: 'shape_and_color') String? shapeAndColor,
    String? texture,
    @JsonKey(name: 'appearance_details') String? appearanceDetails,
    String? pose,
    String? expression,
    String? action,
    String? gender,
    String? orientation,
    int? age,
    String? clothing,
    @JsonKey(name: 'skin_tone_and_texture') String? skinTone,
  }) = _PromptObject;

  factory PromptObject.fromJson(Map<String, dynamic> json) =>
      _$PromptObjectFromJson(json);
}

@freezed
abstract class PromptLighting with _$PromptLighting {
  @JsonSerializable(includeIfNull: false)
  const factory PromptLighting({
    String? conditions,
    String? direction,
    String? shadows,
  }) = _PromptLighting;

  factory PromptLighting.fromJson(Map<String, dynamic> json) =>
      _$PromptLightingFromJson(json);
}

@freezed
abstract class PromptAesthetics with _$PromptAesthetics {
  @JsonSerializable(includeIfNull: false)
  const factory PromptAesthetics({
    String? composition,
    @JsonKey(name: 'color_scheme') String? colorScheme,
    @JsonKey(name: 'mood_atmosphere') String? mood,
  }) = _PromptAesthetics;

  factory PromptAesthetics.fromJson(Map<String, dynamic> json) =>
      _$PromptAestheticsFromJson(json);
}

@freezed
abstract class PromptCamera with _$PromptCamera {
  @JsonSerializable(includeIfNull: false)
  const factory PromptCamera({
    @JsonKey(name: 'camera_angle') String? angle,
    @JsonKey(name: 'lens_focal_length') String? focalLength,
    @JsonKey(name: 'depth_of_field') String? depthOfField,
    String? focus,
  }) = _PromptCamera;

  factory PromptCamera.fromJson(Map<String, dynamic> json) =>
      _$PromptCameraFromJson(json);
}
