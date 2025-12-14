// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GenerationResponse {

@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'structured_prompt') StructuredPrompt? get structuredPrompt; int? get seed;
/// Create a copy of GenerationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenerationResponseCopyWith<GenerationResponse> get copyWith => _$GenerationResponseCopyWithImpl<GenerationResponse>(this as GenerationResponse, _$identity);

  /// Serializes this GenerationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenerationResponse&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.structuredPrompt, structuredPrompt) || other.structuredPrompt == structuredPrompt)&&(identical(other.seed, seed) || other.seed == seed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imageUrl,structuredPrompt,seed);

@override
String toString() {
  return 'GenerationResponse(imageUrl: $imageUrl, structuredPrompt: $structuredPrompt, seed: $seed)';
}


}

/// @nodoc
abstract mixin class $GenerationResponseCopyWith<$Res>  {
  factory $GenerationResponseCopyWith(GenerationResponse value, $Res Function(GenerationResponse) _then) = _$GenerationResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'structured_prompt') StructuredPrompt? structuredPrompt, int? seed
});


$StructuredPromptCopyWith<$Res>? get structuredPrompt;

}
/// @nodoc
class _$GenerationResponseCopyWithImpl<$Res>
    implements $GenerationResponseCopyWith<$Res> {
  _$GenerationResponseCopyWithImpl(this._self, this._then);

  final GenerationResponse _self;
  final $Res Function(GenerationResponse) _then;

/// Create a copy of GenerationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = freezed,Object? structuredPrompt = freezed,Object? seed = freezed,}) {
  return _then(_self.copyWith(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,structuredPrompt: freezed == structuredPrompt ? _self.structuredPrompt : structuredPrompt // ignore: cast_nullable_to_non_nullable
as StructuredPrompt?,seed: freezed == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of GenerationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StructuredPromptCopyWith<$Res>? get structuredPrompt {
    if (_self.structuredPrompt == null) {
    return null;
  }

  return $StructuredPromptCopyWith<$Res>(_self.structuredPrompt!, (value) {
    return _then(_self.copyWith(structuredPrompt: value));
  });
}
}


/// Adds pattern-matching-related methods to [GenerationResponse].
extension GenerationResponsePatterns on GenerationResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenerationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenerationResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenerationResponse value)  $default,){
final _that = this;
switch (_that) {
case _GenerationResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenerationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GenerationResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'structured_prompt')  StructuredPrompt? structuredPrompt,  int? seed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenerationResponse() when $default != null:
return $default(_that.imageUrl,_that.structuredPrompt,_that.seed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'structured_prompt')  StructuredPrompt? structuredPrompt,  int? seed)  $default,) {final _that = this;
switch (_that) {
case _GenerationResponse():
return $default(_that.imageUrl,_that.structuredPrompt,_that.seed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'structured_prompt')  StructuredPrompt? structuredPrompt,  int? seed)?  $default,) {final _that = this;
switch (_that) {
case _GenerationResponse() when $default != null:
return $default(_that.imageUrl,_that.structuredPrompt,_that.seed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GenerationResponse implements GenerationResponse {
  const _GenerationResponse({@JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'structured_prompt') this.structuredPrompt, this.seed});
  factory _GenerationResponse.fromJson(Map<String, dynamic> json) => _$GenerationResponseFromJson(json);

@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'structured_prompt') final  StructuredPrompt? structuredPrompt;
@override final  int? seed;

/// Create a copy of GenerationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenerationResponseCopyWith<_GenerationResponse> get copyWith => __$GenerationResponseCopyWithImpl<_GenerationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenerationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenerationResponse&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.structuredPrompt, structuredPrompt) || other.structuredPrompt == structuredPrompt)&&(identical(other.seed, seed) || other.seed == seed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imageUrl,structuredPrompt,seed);

@override
String toString() {
  return 'GenerationResponse(imageUrl: $imageUrl, structuredPrompt: $structuredPrompt, seed: $seed)';
}


}

/// @nodoc
abstract mixin class _$GenerationResponseCopyWith<$Res> implements $GenerationResponseCopyWith<$Res> {
  factory _$GenerationResponseCopyWith(_GenerationResponse value, $Res Function(_GenerationResponse) _then) = __$GenerationResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'structured_prompt') StructuredPrompt? structuredPrompt, int? seed
});


@override $StructuredPromptCopyWith<$Res>? get structuredPrompt;

}
/// @nodoc
class __$GenerationResponseCopyWithImpl<$Res>
    implements _$GenerationResponseCopyWith<$Res> {
  __$GenerationResponseCopyWithImpl(this._self, this._then);

  final _GenerationResponse _self;
  final $Res Function(_GenerationResponse) _then;

/// Create a copy of GenerationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = freezed,Object? structuredPrompt = freezed,Object? seed = freezed,}) {
  return _then(_GenerationResponse(
imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,structuredPrompt: freezed == structuredPrompt ? _self.structuredPrompt : structuredPrompt // ignore: cast_nullable_to_non_nullable
as StructuredPrompt?,seed: freezed == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of GenerationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StructuredPromptCopyWith<$Res>? get structuredPrompt {
    if (_self.structuredPrompt == null) {
    return null;
  }

  return $StructuredPromptCopyWith<$Res>(_self.structuredPrompt!, (value) {
    return _then(_self.copyWith(structuredPrompt: value));
  });
}
}

// dart format on
