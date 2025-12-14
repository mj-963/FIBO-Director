// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GenerationResponse _$GenerationResponseFromJson(Map<String, dynamic> json) =>
    _GenerationResponse(
      imageUrl: json['image_url'] as String?,
      structuredPrompt: json['structured_prompt'] == null
          ? null
          : StructuredPrompt.fromJson(
              json['structured_prompt'] as Map<String, dynamic>,
            ),
      seed: (json['seed'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GenerationResponseToJson(_GenerationResponse instance) =>
    <String, dynamic>{
      'image_url': instance.imageUrl,
      'structured_prompt': instance.structuredPrompt,
      'seed': instance.seed,
    };
