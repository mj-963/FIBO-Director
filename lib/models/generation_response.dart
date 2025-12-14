// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'structured_prompt.dart';

part 'generation_response.freezed.dart';
part 'generation_response.g.dart';

@freezed
abstract class GenerationResponse with _$GenerationResponse {
  const factory GenerationResponse({
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'structured_prompt') StructuredPrompt? structuredPrompt,
    int? seed,
  }) = _GenerationResponse;

  factory GenerationResponse.fromJson(Map<String, dynamic> json) =>
      _$GenerationResponseFromJson(json);
}
