// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'structured_prompt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StructuredPrompt {

@JsonKey(name: 'short_description') String? get shortDescription; List<PromptObject>? get objects;@JsonKey(name: 'background_setting') String? get backgroundSetting; PromptLighting? get lighting; PromptAesthetics? get aesthetics;@JsonKey(name: 'photographic_characteristics') PromptCamera? get camera;@JsonKey(name: 'style_medium') String? get styleMedium; String? get context;@JsonKey(name: 'artistic_style') String? get artisticStyle;
/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StructuredPromptCopyWith<StructuredPrompt> get copyWith => _$StructuredPromptCopyWithImpl<StructuredPrompt>(this as StructuredPrompt, _$identity);

  /// Serializes this StructuredPrompt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StructuredPrompt&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&const DeepCollectionEquality().equals(other.objects, objects)&&(identical(other.backgroundSetting, backgroundSetting) || other.backgroundSetting == backgroundSetting)&&(identical(other.lighting, lighting) || other.lighting == lighting)&&(identical(other.aesthetics, aesthetics) || other.aesthetics == aesthetics)&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.styleMedium, styleMedium) || other.styleMedium == styleMedium)&&(identical(other.context, context) || other.context == context)&&(identical(other.artisticStyle, artisticStyle) || other.artisticStyle == artisticStyle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shortDescription,const DeepCollectionEquality().hash(objects),backgroundSetting,lighting,aesthetics,camera,styleMedium,context,artisticStyle);

@override
String toString() {
  return 'StructuredPrompt(shortDescription: $shortDescription, objects: $objects, backgroundSetting: $backgroundSetting, lighting: $lighting, aesthetics: $aesthetics, camera: $camera, styleMedium: $styleMedium, context: $context, artisticStyle: $artisticStyle)';
}


}

/// @nodoc
abstract mixin class $StructuredPromptCopyWith<$Res>  {
  factory $StructuredPromptCopyWith(StructuredPrompt value, $Res Function(StructuredPrompt) _then) = _$StructuredPromptCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'short_description') String? shortDescription, List<PromptObject>? objects,@JsonKey(name: 'background_setting') String? backgroundSetting, PromptLighting? lighting, PromptAesthetics? aesthetics,@JsonKey(name: 'photographic_characteristics') PromptCamera? camera,@JsonKey(name: 'style_medium') String? styleMedium, String? context,@JsonKey(name: 'artistic_style') String? artisticStyle
});


$PromptLightingCopyWith<$Res>? get lighting;$PromptAestheticsCopyWith<$Res>? get aesthetics;$PromptCameraCopyWith<$Res>? get camera;

}
/// @nodoc
class _$StructuredPromptCopyWithImpl<$Res>
    implements $StructuredPromptCopyWith<$Res> {
  _$StructuredPromptCopyWithImpl(this._self, this._then);

  final StructuredPrompt _self;
  final $Res Function(StructuredPrompt) _then;

/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shortDescription = freezed,Object? objects = freezed,Object? backgroundSetting = freezed,Object? lighting = freezed,Object? aesthetics = freezed,Object? camera = freezed,Object? styleMedium = freezed,Object? context = freezed,Object? artisticStyle = freezed,}) {
  return _then(_self.copyWith(
shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,objects: freezed == objects ? _self.objects : objects // ignore: cast_nullable_to_non_nullable
as List<PromptObject>?,backgroundSetting: freezed == backgroundSetting ? _self.backgroundSetting : backgroundSetting // ignore: cast_nullable_to_non_nullable
as String?,lighting: freezed == lighting ? _self.lighting : lighting // ignore: cast_nullable_to_non_nullable
as PromptLighting?,aesthetics: freezed == aesthetics ? _self.aesthetics : aesthetics // ignore: cast_nullable_to_non_nullable
as PromptAesthetics?,camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as PromptCamera?,styleMedium: freezed == styleMedium ? _self.styleMedium : styleMedium // ignore: cast_nullable_to_non_nullable
as String?,context: freezed == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String?,artisticStyle: freezed == artisticStyle ? _self.artisticStyle : artisticStyle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromptLightingCopyWith<$Res>? get lighting {
    if (_self.lighting == null) {
    return null;
  }

  return $PromptLightingCopyWith<$Res>(_self.lighting!, (value) {
    return _then(_self.copyWith(lighting: value));
  });
}/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromptAestheticsCopyWith<$Res>? get aesthetics {
    if (_self.aesthetics == null) {
    return null;
  }

  return $PromptAestheticsCopyWith<$Res>(_self.aesthetics!, (value) {
    return _then(_self.copyWith(aesthetics: value));
  });
}/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromptCameraCopyWith<$Res>? get camera {
    if (_self.camera == null) {
    return null;
  }

  return $PromptCameraCopyWith<$Res>(_self.camera!, (value) {
    return _then(_self.copyWith(camera: value));
  });
}
}


/// Adds pattern-matching-related methods to [StructuredPrompt].
extension StructuredPromptPatterns on StructuredPrompt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StructuredPrompt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StructuredPrompt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StructuredPrompt value)  $default,){
final _that = this;
switch (_that) {
case _StructuredPrompt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StructuredPrompt value)?  $default,){
final _that = this;
switch (_that) {
case _StructuredPrompt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'short_description')  String? shortDescription,  List<PromptObject>? objects, @JsonKey(name: 'background_setting')  String? backgroundSetting,  PromptLighting? lighting,  PromptAesthetics? aesthetics, @JsonKey(name: 'photographic_characteristics')  PromptCamera? camera, @JsonKey(name: 'style_medium')  String? styleMedium,  String? context, @JsonKey(name: 'artistic_style')  String? artisticStyle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StructuredPrompt() when $default != null:
return $default(_that.shortDescription,_that.objects,_that.backgroundSetting,_that.lighting,_that.aesthetics,_that.camera,_that.styleMedium,_that.context,_that.artisticStyle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'short_description')  String? shortDescription,  List<PromptObject>? objects, @JsonKey(name: 'background_setting')  String? backgroundSetting,  PromptLighting? lighting,  PromptAesthetics? aesthetics, @JsonKey(name: 'photographic_characteristics')  PromptCamera? camera, @JsonKey(name: 'style_medium')  String? styleMedium,  String? context, @JsonKey(name: 'artistic_style')  String? artisticStyle)  $default,) {final _that = this;
switch (_that) {
case _StructuredPrompt():
return $default(_that.shortDescription,_that.objects,_that.backgroundSetting,_that.lighting,_that.aesthetics,_that.camera,_that.styleMedium,_that.context,_that.artisticStyle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'short_description')  String? shortDescription,  List<PromptObject>? objects, @JsonKey(name: 'background_setting')  String? backgroundSetting,  PromptLighting? lighting,  PromptAesthetics? aesthetics, @JsonKey(name: 'photographic_characteristics')  PromptCamera? camera, @JsonKey(name: 'style_medium')  String? styleMedium,  String? context, @JsonKey(name: 'artistic_style')  String? artisticStyle)?  $default,) {final _that = this;
switch (_that) {
case _StructuredPrompt() when $default != null:
return $default(_that.shortDescription,_that.objects,_that.backgroundSetting,_that.lighting,_that.aesthetics,_that.camera,_that.styleMedium,_that.context,_that.artisticStyle);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class _StructuredPrompt implements StructuredPrompt {
  const _StructuredPrompt({@JsonKey(name: 'short_description') this.shortDescription, final  List<PromptObject>? objects, @JsonKey(name: 'background_setting') this.backgroundSetting, this.lighting, this.aesthetics, @JsonKey(name: 'photographic_characteristics') this.camera, @JsonKey(name: 'style_medium') this.styleMedium, this.context, @JsonKey(name: 'artistic_style') this.artisticStyle}): _objects = objects;
  factory _StructuredPrompt.fromJson(Map<String, dynamic> json) => _$StructuredPromptFromJson(json);

@override@JsonKey(name: 'short_description') final  String? shortDescription;
 final  List<PromptObject>? _objects;
@override List<PromptObject>? get objects {
  final value = _objects;
  if (value == null) return null;
  if (_objects is EqualUnmodifiableListView) return _objects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'background_setting') final  String? backgroundSetting;
@override final  PromptLighting? lighting;
@override final  PromptAesthetics? aesthetics;
@override@JsonKey(name: 'photographic_characteristics') final  PromptCamera? camera;
@override@JsonKey(name: 'style_medium') final  String? styleMedium;
@override final  String? context;
@override@JsonKey(name: 'artistic_style') final  String? artisticStyle;

/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StructuredPromptCopyWith<_StructuredPrompt> get copyWith => __$StructuredPromptCopyWithImpl<_StructuredPrompt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StructuredPromptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StructuredPrompt&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&const DeepCollectionEquality().equals(other._objects, _objects)&&(identical(other.backgroundSetting, backgroundSetting) || other.backgroundSetting == backgroundSetting)&&(identical(other.lighting, lighting) || other.lighting == lighting)&&(identical(other.aesthetics, aesthetics) || other.aesthetics == aesthetics)&&(identical(other.camera, camera) || other.camera == camera)&&(identical(other.styleMedium, styleMedium) || other.styleMedium == styleMedium)&&(identical(other.context, context) || other.context == context)&&(identical(other.artisticStyle, artisticStyle) || other.artisticStyle == artisticStyle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shortDescription,const DeepCollectionEquality().hash(_objects),backgroundSetting,lighting,aesthetics,camera,styleMedium,context,artisticStyle);

@override
String toString() {
  return 'StructuredPrompt(shortDescription: $shortDescription, objects: $objects, backgroundSetting: $backgroundSetting, lighting: $lighting, aesthetics: $aesthetics, camera: $camera, styleMedium: $styleMedium, context: $context, artisticStyle: $artisticStyle)';
}


}

/// @nodoc
abstract mixin class _$StructuredPromptCopyWith<$Res> implements $StructuredPromptCopyWith<$Res> {
  factory _$StructuredPromptCopyWith(_StructuredPrompt value, $Res Function(_StructuredPrompt) _then) = __$StructuredPromptCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'short_description') String? shortDescription, List<PromptObject>? objects,@JsonKey(name: 'background_setting') String? backgroundSetting, PromptLighting? lighting, PromptAesthetics? aesthetics,@JsonKey(name: 'photographic_characteristics') PromptCamera? camera,@JsonKey(name: 'style_medium') String? styleMedium, String? context,@JsonKey(name: 'artistic_style') String? artisticStyle
});


@override $PromptLightingCopyWith<$Res>? get lighting;@override $PromptAestheticsCopyWith<$Res>? get aesthetics;@override $PromptCameraCopyWith<$Res>? get camera;

}
/// @nodoc
class __$StructuredPromptCopyWithImpl<$Res>
    implements _$StructuredPromptCopyWith<$Res> {
  __$StructuredPromptCopyWithImpl(this._self, this._then);

  final _StructuredPrompt _self;
  final $Res Function(_StructuredPrompt) _then;

/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shortDescription = freezed,Object? objects = freezed,Object? backgroundSetting = freezed,Object? lighting = freezed,Object? aesthetics = freezed,Object? camera = freezed,Object? styleMedium = freezed,Object? context = freezed,Object? artisticStyle = freezed,}) {
  return _then(_StructuredPrompt(
shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,objects: freezed == objects ? _self._objects : objects // ignore: cast_nullable_to_non_nullable
as List<PromptObject>?,backgroundSetting: freezed == backgroundSetting ? _self.backgroundSetting : backgroundSetting // ignore: cast_nullable_to_non_nullable
as String?,lighting: freezed == lighting ? _self.lighting : lighting // ignore: cast_nullable_to_non_nullable
as PromptLighting?,aesthetics: freezed == aesthetics ? _self.aesthetics : aesthetics // ignore: cast_nullable_to_non_nullable
as PromptAesthetics?,camera: freezed == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as PromptCamera?,styleMedium: freezed == styleMedium ? _self.styleMedium : styleMedium // ignore: cast_nullable_to_non_nullable
as String?,context: freezed == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String?,artisticStyle: freezed == artisticStyle ? _self.artisticStyle : artisticStyle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromptLightingCopyWith<$Res>? get lighting {
    if (_self.lighting == null) {
    return null;
  }

  return $PromptLightingCopyWith<$Res>(_self.lighting!, (value) {
    return _then(_self.copyWith(lighting: value));
  });
}/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromptAestheticsCopyWith<$Res>? get aesthetics {
    if (_self.aesthetics == null) {
    return null;
  }

  return $PromptAestheticsCopyWith<$Res>(_self.aesthetics!, (value) {
    return _then(_self.copyWith(aesthetics: value));
  });
}/// Create a copy of StructuredPrompt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromptCameraCopyWith<$Res>? get camera {
    if (_self.camera == null) {
    return null;
  }

  return $PromptCameraCopyWith<$Res>(_self.camera!, (value) {
    return _then(_self.copyWith(camera: value));
  });
}
}


/// @nodoc
mixin _$PromptObject {

 String? get description; String? get location; String? get relationship;@JsonKey(name: 'relative_size') String? get relativeSize;@JsonKey(name: 'shape_and_color') String? get shapeAndColor; String? get texture;@JsonKey(name: 'appearance_details') String? get appearanceDetails; String? get pose; String? get expression; String? get action; String? get gender; String? get orientation; int? get age; String? get clothing;@JsonKey(name: 'skin_tone_and_texture') String? get skinTone;
/// Create a copy of PromptObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromptObjectCopyWith<PromptObject> get copyWith => _$PromptObjectCopyWithImpl<PromptObject>(this as PromptObject, _$identity);

  /// Serializes this PromptObject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromptObject&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.relationship, relationship) || other.relationship == relationship)&&(identical(other.relativeSize, relativeSize) || other.relativeSize == relativeSize)&&(identical(other.shapeAndColor, shapeAndColor) || other.shapeAndColor == shapeAndColor)&&(identical(other.texture, texture) || other.texture == texture)&&(identical(other.appearanceDetails, appearanceDetails) || other.appearanceDetails == appearanceDetails)&&(identical(other.pose, pose) || other.pose == pose)&&(identical(other.expression, expression) || other.expression == expression)&&(identical(other.action, action) || other.action == action)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.age, age) || other.age == age)&&(identical(other.clothing, clothing) || other.clothing == clothing)&&(identical(other.skinTone, skinTone) || other.skinTone == skinTone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,location,relationship,relativeSize,shapeAndColor,texture,appearanceDetails,pose,expression,action,gender,orientation,age,clothing,skinTone);

@override
String toString() {
  return 'PromptObject(description: $description, location: $location, relationship: $relationship, relativeSize: $relativeSize, shapeAndColor: $shapeAndColor, texture: $texture, appearanceDetails: $appearanceDetails, pose: $pose, expression: $expression, action: $action, gender: $gender, orientation: $orientation, age: $age, clothing: $clothing, skinTone: $skinTone)';
}


}

/// @nodoc
abstract mixin class $PromptObjectCopyWith<$Res>  {
  factory $PromptObjectCopyWith(PromptObject value, $Res Function(PromptObject) _then) = _$PromptObjectCopyWithImpl;
@useResult
$Res call({
 String? description, String? location, String? relationship,@JsonKey(name: 'relative_size') String? relativeSize,@JsonKey(name: 'shape_and_color') String? shapeAndColor, String? texture,@JsonKey(name: 'appearance_details') String? appearanceDetails, String? pose, String? expression, String? action, String? gender, String? orientation, int? age, String? clothing,@JsonKey(name: 'skin_tone_and_texture') String? skinTone
});




}
/// @nodoc
class _$PromptObjectCopyWithImpl<$Res>
    implements $PromptObjectCopyWith<$Res> {
  _$PromptObjectCopyWithImpl(this._self, this._then);

  final PromptObject _self;
  final $Res Function(PromptObject) _then;

/// Create a copy of PromptObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? description = freezed,Object? location = freezed,Object? relationship = freezed,Object? relativeSize = freezed,Object? shapeAndColor = freezed,Object? texture = freezed,Object? appearanceDetails = freezed,Object? pose = freezed,Object? expression = freezed,Object? action = freezed,Object? gender = freezed,Object? orientation = freezed,Object? age = freezed,Object? clothing = freezed,Object? skinTone = freezed,}) {
  return _then(_self.copyWith(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,relationship: freezed == relationship ? _self.relationship : relationship // ignore: cast_nullable_to_non_nullable
as String?,relativeSize: freezed == relativeSize ? _self.relativeSize : relativeSize // ignore: cast_nullable_to_non_nullable
as String?,shapeAndColor: freezed == shapeAndColor ? _self.shapeAndColor : shapeAndColor // ignore: cast_nullable_to_non_nullable
as String?,texture: freezed == texture ? _self.texture : texture // ignore: cast_nullable_to_non_nullable
as String?,appearanceDetails: freezed == appearanceDetails ? _self.appearanceDetails : appearanceDetails // ignore: cast_nullable_to_non_nullable
as String?,pose: freezed == pose ? _self.pose : pose // ignore: cast_nullable_to_non_nullable
as String?,expression: freezed == expression ? _self.expression : expression // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,orientation: freezed == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,clothing: freezed == clothing ? _self.clothing : clothing // ignore: cast_nullable_to_non_nullable
as String?,skinTone: freezed == skinTone ? _self.skinTone : skinTone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PromptObject].
extension PromptObjectPatterns on PromptObject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromptObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromptObject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromptObject value)  $default,){
final _that = this;
switch (_that) {
case _PromptObject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromptObject value)?  $default,){
final _that = this;
switch (_that) {
case _PromptObject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? description,  String? location,  String? relationship, @JsonKey(name: 'relative_size')  String? relativeSize, @JsonKey(name: 'shape_and_color')  String? shapeAndColor,  String? texture, @JsonKey(name: 'appearance_details')  String? appearanceDetails,  String? pose,  String? expression,  String? action,  String? gender,  String? orientation,  int? age,  String? clothing, @JsonKey(name: 'skin_tone_and_texture')  String? skinTone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromptObject() when $default != null:
return $default(_that.description,_that.location,_that.relationship,_that.relativeSize,_that.shapeAndColor,_that.texture,_that.appearanceDetails,_that.pose,_that.expression,_that.action,_that.gender,_that.orientation,_that.age,_that.clothing,_that.skinTone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? description,  String? location,  String? relationship, @JsonKey(name: 'relative_size')  String? relativeSize, @JsonKey(name: 'shape_and_color')  String? shapeAndColor,  String? texture, @JsonKey(name: 'appearance_details')  String? appearanceDetails,  String? pose,  String? expression,  String? action,  String? gender,  String? orientation,  int? age,  String? clothing, @JsonKey(name: 'skin_tone_and_texture')  String? skinTone)  $default,) {final _that = this;
switch (_that) {
case _PromptObject():
return $default(_that.description,_that.location,_that.relationship,_that.relativeSize,_that.shapeAndColor,_that.texture,_that.appearanceDetails,_that.pose,_that.expression,_that.action,_that.gender,_that.orientation,_that.age,_that.clothing,_that.skinTone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? description,  String? location,  String? relationship, @JsonKey(name: 'relative_size')  String? relativeSize, @JsonKey(name: 'shape_and_color')  String? shapeAndColor,  String? texture, @JsonKey(name: 'appearance_details')  String? appearanceDetails,  String? pose,  String? expression,  String? action,  String? gender,  String? orientation,  int? age,  String? clothing, @JsonKey(name: 'skin_tone_and_texture')  String? skinTone)?  $default,) {final _that = this;
switch (_that) {
case _PromptObject() when $default != null:
return $default(_that.description,_that.location,_that.relationship,_that.relativeSize,_that.shapeAndColor,_that.texture,_that.appearanceDetails,_that.pose,_that.expression,_that.action,_that.gender,_that.orientation,_that.age,_that.clothing,_that.skinTone);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _PromptObject implements PromptObject {
  const _PromptObject({this.description, this.location, this.relationship, @JsonKey(name: 'relative_size') this.relativeSize, @JsonKey(name: 'shape_and_color') this.shapeAndColor, this.texture, @JsonKey(name: 'appearance_details') this.appearanceDetails, this.pose, this.expression, this.action, this.gender, this.orientation, this.age, this.clothing, @JsonKey(name: 'skin_tone_and_texture') this.skinTone});
  factory _PromptObject.fromJson(Map<String, dynamic> json) => _$PromptObjectFromJson(json);

@override final  String? description;
@override final  String? location;
@override final  String? relationship;
@override@JsonKey(name: 'relative_size') final  String? relativeSize;
@override@JsonKey(name: 'shape_and_color') final  String? shapeAndColor;
@override final  String? texture;
@override@JsonKey(name: 'appearance_details') final  String? appearanceDetails;
@override final  String? pose;
@override final  String? expression;
@override final  String? action;
@override final  String? gender;
@override final  String? orientation;
@override final  int? age;
@override final  String? clothing;
@override@JsonKey(name: 'skin_tone_and_texture') final  String? skinTone;

/// Create a copy of PromptObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromptObjectCopyWith<_PromptObject> get copyWith => __$PromptObjectCopyWithImpl<_PromptObject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromptObjectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromptObject&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.relationship, relationship) || other.relationship == relationship)&&(identical(other.relativeSize, relativeSize) || other.relativeSize == relativeSize)&&(identical(other.shapeAndColor, shapeAndColor) || other.shapeAndColor == shapeAndColor)&&(identical(other.texture, texture) || other.texture == texture)&&(identical(other.appearanceDetails, appearanceDetails) || other.appearanceDetails == appearanceDetails)&&(identical(other.pose, pose) || other.pose == pose)&&(identical(other.expression, expression) || other.expression == expression)&&(identical(other.action, action) || other.action == action)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.age, age) || other.age == age)&&(identical(other.clothing, clothing) || other.clothing == clothing)&&(identical(other.skinTone, skinTone) || other.skinTone == skinTone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,location,relationship,relativeSize,shapeAndColor,texture,appearanceDetails,pose,expression,action,gender,orientation,age,clothing,skinTone);

@override
String toString() {
  return 'PromptObject(description: $description, location: $location, relationship: $relationship, relativeSize: $relativeSize, shapeAndColor: $shapeAndColor, texture: $texture, appearanceDetails: $appearanceDetails, pose: $pose, expression: $expression, action: $action, gender: $gender, orientation: $orientation, age: $age, clothing: $clothing, skinTone: $skinTone)';
}


}

/// @nodoc
abstract mixin class _$PromptObjectCopyWith<$Res> implements $PromptObjectCopyWith<$Res> {
  factory _$PromptObjectCopyWith(_PromptObject value, $Res Function(_PromptObject) _then) = __$PromptObjectCopyWithImpl;
@override @useResult
$Res call({
 String? description, String? location, String? relationship,@JsonKey(name: 'relative_size') String? relativeSize,@JsonKey(name: 'shape_and_color') String? shapeAndColor, String? texture,@JsonKey(name: 'appearance_details') String? appearanceDetails, String? pose, String? expression, String? action, String? gender, String? orientation, int? age, String? clothing,@JsonKey(name: 'skin_tone_and_texture') String? skinTone
});




}
/// @nodoc
class __$PromptObjectCopyWithImpl<$Res>
    implements _$PromptObjectCopyWith<$Res> {
  __$PromptObjectCopyWithImpl(this._self, this._then);

  final _PromptObject _self;
  final $Res Function(_PromptObject) _then;

/// Create a copy of PromptObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? description = freezed,Object? location = freezed,Object? relationship = freezed,Object? relativeSize = freezed,Object? shapeAndColor = freezed,Object? texture = freezed,Object? appearanceDetails = freezed,Object? pose = freezed,Object? expression = freezed,Object? action = freezed,Object? gender = freezed,Object? orientation = freezed,Object? age = freezed,Object? clothing = freezed,Object? skinTone = freezed,}) {
  return _then(_PromptObject(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,relationship: freezed == relationship ? _self.relationship : relationship // ignore: cast_nullable_to_non_nullable
as String?,relativeSize: freezed == relativeSize ? _self.relativeSize : relativeSize // ignore: cast_nullable_to_non_nullable
as String?,shapeAndColor: freezed == shapeAndColor ? _self.shapeAndColor : shapeAndColor // ignore: cast_nullable_to_non_nullable
as String?,texture: freezed == texture ? _self.texture : texture // ignore: cast_nullable_to_non_nullable
as String?,appearanceDetails: freezed == appearanceDetails ? _self.appearanceDetails : appearanceDetails // ignore: cast_nullable_to_non_nullable
as String?,pose: freezed == pose ? _self.pose : pose // ignore: cast_nullable_to_non_nullable
as String?,expression: freezed == expression ? _self.expression : expression // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,orientation: freezed == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,clothing: freezed == clothing ? _self.clothing : clothing // ignore: cast_nullable_to_non_nullable
as String?,skinTone: freezed == skinTone ? _self.skinTone : skinTone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PromptLighting {

 String? get conditions; String? get direction; String? get shadows;
/// Create a copy of PromptLighting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromptLightingCopyWith<PromptLighting> get copyWith => _$PromptLightingCopyWithImpl<PromptLighting>(this as PromptLighting, _$identity);

  /// Serializes this PromptLighting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromptLighting&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.shadows, shadows) || other.shadows == shadows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,conditions,direction,shadows);

@override
String toString() {
  return 'PromptLighting(conditions: $conditions, direction: $direction, shadows: $shadows)';
}


}

/// @nodoc
abstract mixin class $PromptLightingCopyWith<$Res>  {
  factory $PromptLightingCopyWith(PromptLighting value, $Res Function(PromptLighting) _then) = _$PromptLightingCopyWithImpl;
@useResult
$Res call({
 String? conditions, String? direction, String? shadows
});




}
/// @nodoc
class _$PromptLightingCopyWithImpl<$Res>
    implements $PromptLightingCopyWith<$Res> {
  _$PromptLightingCopyWithImpl(this._self, this._then);

  final PromptLighting _self;
  final $Res Function(PromptLighting) _then;

/// Create a copy of PromptLighting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conditions = freezed,Object? direction = freezed,Object? shadows = freezed,}) {
  return _then(_self.copyWith(
conditions: freezed == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as String?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,shadows: freezed == shadows ? _self.shadows : shadows // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PromptLighting].
extension PromptLightingPatterns on PromptLighting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromptLighting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromptLighting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromptLighting value)  $default,){
final _that = this;
switch (_that) {
case _PromptLighting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromptLighting value)?  $default,){
final _that = this;
switch (_that) {
case _PromptLighting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? conditions,  String? direction,  String? shadows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromptLighting() when $default != null:
return $default(_that.conditions,_that.direction,_that.shadows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? conditions,  String? direction,  String? shadows)  $default,) {final _that = this;
switch (_that) {
case _PromptLighting():
return $default(_that.conditions,_that.direction,_that.shadows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? conditions,  String? direction,  String? shadows)?  $default,) {final _that = this;
switch (_that) {
case _PromptLighting() when $default != null:
return $default(_that.conditions,_that.direction,_that.shadows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _PromptLighting implements PromptLighting {
  const _PromptLighting({this.conditions, this.direction, this.shadows});
  factory _PromptLighting.fromJson(Map<String, dynamic> json) => _$PromptLightingFromJson(json);

@override final  String? conditions;
@override final  String? direction;
@override final  String? shadows;

/// Create a copy of PromptLighting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromptLightingCopyWith<_PromptLighting> get copyWith => __$PromptLightingCopyWithImpl<_PromptLighting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromptLightingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromptLighting&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.shadows, shadows) || other.shadows == shadows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,conditions,direction,shadows);

@override
String toString() {
  return 'PromptLighting(conditions: $conditions, direction: $direction, shadows: $shadows)';
}


}

/// @nodoc
abstract mixin class _$PromptLightingCopyWith<$Res> implements $PromptLightingCopyWith<$Res> {
  factory _$PromptLightingCopyWith(_PromptLighting value, $Res Function(_PromptLighting) _then) = __$PromptLightingCopyWithImpl;
@override @useResult
$Res call({
 String? conditions, String? direction, String? shadows
});




}
/// @nodoc
class __$PromptLightingCopyWithImpl<$Res>
    implements _$PromptLightingCopyWith<$Res> {
  __$PromptLightingCopyWithImpl(this._self, this._then);

  final _PromptLighting _self;
  final $Res Function(_PromptLighting) _then;

/// Create a copy of PromptLighting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conditions = freezed,Object? direction = freezed,Object? shadows = freezed,}) {
  return _then(_PromptLighting(
conditions: freezed == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as String?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,shadows: freezed == shadows ? _self.shadows : shadows // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PromptAesthetics {

 String? get composition;@JsonKey(name: 'color_scheme') String? get colorScheme;@JsonKey(name: 'mood_atmosphere') String? get mood;
/// Create a copy of PromptAesthetics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromptAestheticsCopyWith<PromptAesthetics> get copyWith => _$PromptAestheticsCopyWithImpl<PromptAesthetics>(this as PromptAesthetics, _$identity);

  /// Serializes this PromptAesthetics to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromptAesthetics&&(identical(other.composition, composition) || other.composition == composition)&&(identical(other.colorScheme, colorScheme) || other.colorScheme == colorScheme)&&(identical(other.mood, mood) || other.mood == mood));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,composition,colorScheme,mood);

@override
String toString() {
  return 'PromptAesthetics(composition: $composition, colorScheme: $colorScheme, mood: $mood)';
}


}

/// @nodoc
abstract mixin class $PromptAestheticsCopyWith<$Res>  {
  factory $PromptAestheticsCopyWith(PromptAesthetics value, $Res Function(PromptAesthetics) _then) = _$PromptAestheticsCopyWithImpl;
@useResult
$Res call({
 String? composition,@JsonKey(name: 'color_scheme') String? colorScheme,@JsonKey(name: 'mood_atmosphere') String? mood
});




}
/// @nodoc
class _$PromptAestheticsCopyWithImpl<$Res>
    implements $PromptAestheticsCopyWith<$Res> {
  _$PromptAestheticsCopyWithImpl(this._self, this._then);

  final PromptAesthetics _self;
  final $Res Function(PromptAesthetics) _then;

/// Create a copy of PromptAesthetics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? composition = freezed,Object? colorScheme = freezed,Object? mood = freezed,}) {
  return _then(_self.copyWith(
composition: freezed == composition ? _self.composition : composition // ignore: cast_nullable_to_non_nullable
as String?,colorScheme: freezed == colorScheme ? _self.colorScheme : colorScheme // ignore: cast_nullable_to_non_nullable
as String?,mood: freezed == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PromptAesthetics].
extension PromptAestheticsPatterns on PromptAesthetics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromptAesthetics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromptAesthetics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromptAesthetics value)  $default,){
final _that = this;
switch (_that) {
case _PromptAesthetics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromptAesthetics value)?  $default,){
final _that = this;
switch (_that) {
case _PromptAesthetics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? composition, @JsonKey(name: 'color_scheme')  String? colorScheme, @JsonKey(name: 'mood_atmosphere')  String? mood)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromptAesthetics() when $default != null:
return $default(_that.composition,_that.colorScheme,_that.mood);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? composition, @JsonKey(name: 'color_scheme')  String? colorScheme, @JsonKey(name: 'mood_atmosphere')  String? mood)  $default,) {final _that = this;
switch (_that) {
case _PromptAesthetics():
return $default(_that.composition,_that.colorScheme,_that.mood);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? composition, @JsonKey(name: 'color_scheme')  String? colorScheme, @JsonKey(name: 'mood_atmosphere')  String? mood)?  $default,) {final _that = this;
switch (_that) {
case _PromptAesthetics() when $default != null:
return $default(_that.composition,_that.colorScheme,_that.mood);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _PromptAesthetics implements PromptAesthetics {
  const _PromptAesthetics({this.composition, @JsonKey(name: 'color_scheme') this.colorScheme, @JsonKey(name: 'mood_atmosphere') this.mood});
  factory _PromptAesthetics.fromJson(Map<String, dynamic> json) => _$PromptAestheticsFromJson(json);

@override final  String? composition;
@override@JsonKey(name: 'color_scheme') final  String? colorScheme;
@override@JsonKey(name: 'mood_atmosphere') final  String? mood;

/// Create a copy of PromptAesthetics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromptAestheticsCopyWith<_PromptAesthetics> get copyWith => __$PromptAestheticsCopyWithImpl<_PromptAesthetics>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromptAestheticsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromptAesthetics&&(identical(other.composition, composition) || other.composition == composition)&&(identical(other.colorScheme, colorScheme) || other.colorScheme == colorScheme)&&(identical(other.mood, mood) || other.mood == mood));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,composition,colorScheme,mood);

@override
String toString() {
  return 'PromptAesthetics(composition: $composition, colorScheme: $colorScheme, mood: $mood)';
}


}

/// @nodoc
abstract mixin class _$PromptAestheticsCopyWith<$Res> implements $PromptAestheticsCopyWith<$Res> {
  factory _$PromptAestheticsCopyWith(_PromptAesthetics value, $Res Function(_PromptAesthetics) _then) = __$PromptAestheticsCopyWithImpl;
@override @useResult
$Res call({
 String? composition,@JsonKey(name: 'color_scheme') String? colorScheme,@JsonKey(name: 'mood_atmosphere') String? mood
});




}
/// @nodoc
class __$PromptAestheticsCopyWithImpl<$Res>
    implements _$PromptAestheticsCopyWith<$Res> {
  __$PromptAestheticsCopyWithImpl(this._self, this._then);

  final _PromptAesthetics _self;
  final $Res Function(_PromptAesthetics) _then;

/// Create a copy of PromptAesthetics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? composition = freezed,Object? colorScheme = freezed,Object? mood = freezed,}) {
  return _then(_PromptAesthetics(
composition: freezed == composition ? _self.composition : composition // ignore: cast_nullable_to_non_nullable
as String?,colorScheme: freezed == colorScheme ? _self.colorScheme : colorScheme // ignore: cast_nullable_to_non_nullable
as String?,mood: freezed == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PromptCamera {

@JsonKey(name: 'camera_angle') String? get angle;@JsonKey(name: 'lens_focal_length') String? get focalLength;@JsonKey(name: 'depth_of_field') String? get depthOfField; String? get focus;
/// Create a copy of PromptCamera
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromptCameraCopyWith<PromptCamera> get copyWith => _$PromptCameraCopyWithImpl<PromptCamera>(this as PromptCamera, _$identity);

  /// Serializes this PromptCamera to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromptCamera&&(identical(other.angle, angle) || other.angle == angle)&&(identical(other.focalLength, focalLength) || other.focalLength == focalLength)&&(identical(other.depthOfField, depthOfField) || other.depthOfField == depthOfField)&&(identical(other.focus, focus) || other.focus == focus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,angle,focalLength,depthOfField,focus);

@override
String toString() {
  return 'PromptCamera(angle: $angle, focalLength: $focalLength, depthOfField: $depthOfField, focus: $focus)';
}


}

/// @nodoc
abstract mixin class $PromptCameraCopyWith<$Res>  {
  factory $PromptCameraCopyWith(PromptCamera value, $Res Function(PromptCamera) _then) = _$PromptCameraCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'camera_angle') String? angle,@JsonKey(name: 'lens_focal_length') String? focalLength,@JsonKey(name: 'depth_of_field') String? depthOfField, String? focus
});




}
/// @nodoc
class _$PromptCameraCopyWithImpl<$Res>
    implements $PromptCameraCopyWith<$Res> {
  _$PromptCameraCopyWithImpl(this._self, this._then);

  final PromptCamera _self;
  final $Res Function(PromptCamera) _then;

/// Create a copy of PromptCamera
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? angle = freezed,Object? focalLength = freezed,Object? depthOfField = freezed,Object? focus = freezed,}) {
  return _then(_self.copyWith(
angle: freezed == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as String?,focalLength: freezed == focalLength ? _self.focalLength : focalLength // ignore: cast_nullable_to_non_nullable
as String?,depthOfField: freezed == depthOfField ? _self.depthOfField : depthOfField // ignore: cast_nullable_to_non_nullable
as String?,focus: freezed == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PromptCamera].
extension PromptCameraPatterns on PromptCamera {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromptCamera value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromptCamera() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromptCamera value)  $default,){
final _that = this;
switch (_that) {
case _PromptCamera():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromptCamera value)?  $default,){
final _that = this;
switch (_that) {
case _PromptCamera() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'camera_angle')  String? angle, @JsonKey(name: 'lens_focal_length')  String? focalLength, @JsonKey(name: 'depth_of_field')  String? depthOfField,  String? focus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromptCamera() when $default != null:
return $default(_that.angle,_that.focalLength,_that.depthOfField,_that.focus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'camera_angle')  String? angle, @JsonKey(name: 'lens_focal_length')  String? focalLength, @JsonKey(name: 'depth_of_field')  String? depthOfField,  String? focus)  $default,) {final _that = this;
switch (_that) {
case _PromptCamera():
return $default(_that.angle,_that.focalLength,_that.depthOfField,_that.focus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'camera_angle')  String? angle, @JsonKey(name: 'lens_focal_length')  String? focalLength, @JsonKey(name: 'depth_of_field')  String? depthOfField,  String? focus)?  $default,) {final _that = this;
switch (_that) {
case _PromptCamera() when $default != null:
return $default(_that.angle,_that.focalLength,_that.depthOfField,_that.focus);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _PromptCamera implements PromptCamera {
  const _PromptCamera({@JsonKey(name: 'camera_angle') this.angle, @JsonKey(name: 'lens_focal_length') this.focalLength, @JsonKey(name: 'depth_of_field') this.depthOfField, this.focus});
  factory _PromptCamera.fromJson(Map<String, dynamic> json) => _$PromptCameraFromJson(json);

@override@JsonKey(name: 'camera_angle') final  String? angle;
@override@JsonKey(name: 'lens_focal_length') final  String? focalLength;
@override@JsonKey(name: 'depth_of_field') final  String? depthOfField;
@override final  String? focus;

/// Create a copy of PromptCamera
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromptCameraCopyWith<_PromptCamera> get copyWith => __$PromptCameraCopyWithImpl<_PromptCamera>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromptCameraToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromptCamera&&(identical(other.angle, angle) || other.angle == angle)&&(identical(other.focalLength, focalLength) || other.focalLength == focalLength)&&(identical(other.depthOfField, depthOfField) || other.depthOfField == depthOfField)&&(identical(other.focus, focus) || other.focus == focus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,angle,focalLength,depthOfField,focus);

@override
String toString() {
  return 'PromptCamera(angle: $angle, focalLength: $focalLength, depthOfField: $depthOfField, focus: $focus)';
}


}

/// @nodoc
abstract mixin class _$PromptCameraCopyWith<$Res> implements $PromptCameraCopyWith<$Res> {
  factory _$PromptCameraCopyWith(_PromptCamera value, $Res Function(_PromptCamera) _then) = __$PromptCameraCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'camera_angle') String? angle,@JsonKey(name: 'lens_focal_length') String? focalLength,@JsonKey(name: 'depth_of_field') String? depthOfField, String? focus
});




}
/// @nodoc
class __$PromptCameraCopyWithImpl<$Res>
    implements _$PromptCameraCopyWith<$Res> {
  __$PromptCameraCopyWithImpl(this._self, this._then);

  final _PromptCamera _self;
  final $Res Function(_PromptCamera) _then;

/// Create a copy of PromptCamera
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? angle = freezed,Object? focalLength = freezed,Object? depthOfField = freezed,Object? focus = freezed,}) {
  return _then(_PromptCamera(
angle: freezed == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as String?,focalLength: freezed == focalLength ? _self.focalLength : focalLength // ignore: cast_nullable_to_non_nullable
as String?,depthOfField: freezed == depthOfField ? _self.depthOfField : depthOfField // ignore: cast_nullable_to_non_nullable
as String?,focus: freezed == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
