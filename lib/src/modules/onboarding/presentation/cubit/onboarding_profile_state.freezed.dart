// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingProfileState {

 MeasurementUnit get unit; ProfileGender? get gender; double? get canonicalHeightCm; double? get canonicalWeightKg; String get heightInput; String get weightInput; ProfileFieldError? get heightError; ProfileFieldError? get weightError; bool get isSubmitting; bool get isCompleted; bool get isSkipped; String? get errorMessage;
/// Create a copy of OnboardingProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingProfileStateCopyWith<OnboardingProfileState> get copyWith => _$OnboardingProfileStateCopyWithImpl<OnboardingProfileState>(this as OnboardingProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingProfileState&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.canonicalHeightCm, _this.canonicalHeightCm) || other.canonicalHeightCm == _this.canonicalHeightCm)&&(identical(other.canonicalWeightKg, _this.canonicalWeightKg) || other.canonicalWeightKg == _this.canonicalWeightKg)&&(identical(other.heightInput, _this.heightInput) || other.heightInput == _this.heightInput)&&(identical(other.weightInput, _this.weightInput) || other.weightInput == _this.weightInput)&&(identical(other.heightError, _this.heightError) || other.heightError == _this.heightError)&&(identical(other.weightError, _this.weightError) || other.weightError == _this.weightError)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.isSkipped, _this.isSkipped) || other.isSkipped == _this.isSkipped)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as OnboardingProfileState;
  return Object.hash(runtimeType,_this.unit,_this.gender,_this.canonicalHeightCm,_this.canonicalWeightKg,_this.heightInput,_this.weightInput,_this.heightError,_this.weightError,_this.isSubmitting,_this.isCompleted,_this.isSkipped,_this.errorMessage);
}

@override
String toString() {
  final _this = this as OnboardingProfileState;
  return 'OnboardingProfileState(unit: ${_this.unit}, gender: ${_this.gender}, canonicalHeightCm: ${_this.canonicalHeightCm}, canonicalWeightKg: ${_this.canonicalWeightKg}, heightInput: ${_this.heightInput}, weightInput: ${_this.weightInput}, heightError: ${_this.heightError}, weightError: ${_this.weightError}, isSubmitting: ${_this.isSubmitting}, isCompleted: ${_this.isCompleted}, isSkipped: ${_this.isSkipped}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $OnboardingProfileStateCopyWith<$Res>  {
  factory $OnboardingProfileStateCopyWith(OnboardingProfileState value, $Res Function(OnboardingProfileState) _then) = _$OnboardingProfileStateCopyWithImpl;
@useResult
$Res call({
 MeasurementUnit unit, ProfileGender? gender, double? canonicalHeightCm, double? canonicalWeightKg, String heightInput, String weightInput, ProfileFieldError? heightError, ProfileFieldError? weightError, bool isSubmitting, bool isCompleted, bool isSkipped, String? errorMessage
});




}
/// @nodoc
class _$OnboardingProfileStateCopyWithImpl<$Res>
    implements $OnboardingProfileStateCopyWith<$Res> {
  _$OnboardingProfileStateCopyWithImpl(this._self, this._then);

  final OnboardingProfileState _self;
  final $Res Function(OnboardingProfileState) _then;

/// Create a copy of OnboardingProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unit = null,Object? gender = freezed,Object? canonicalHeightCm = freezed,Object? canonicalWeightKg = freezed,Object? heightInput = null,Object? weightInput = null,Object? heightError = freezed,Object? weightError = freezed,Object? isSubmitting = null,Object? isCompleted = null,Object? isSkipped = null,Object? errorMessage = freezed,}) {
  return _then(OnboardingProfileState(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as ProfileGender?,canonicalHeightCm: freezed == canonicalHeightCm ? _self.canonicalHeightCm : canonicalHeightCm // ignore: cast_nullable_to_non_nullable
as double?,canonicalWeightKg: freezed == canonicalWeightKg ? _self.canonicalWeightKg : canonicalWeightKg // ignore: cast_nullable_to_non_nullable
as double?,heightInput: null == heightInput ? _self.heightInput : heightInput // ignore: cast_nullable_to_non_nullable
as String,weightInput: null == weightInput ? _self.weightInput : weightInput // ignore: cast_nullable_to_non_nullable
as String,heightError: freezed == heightError ? _self.heightError : heightError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,weightError: freezed == weightError ? _self.weightError : weightError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isSkipped: null == isSkipped ? _self.isSkipped : isSkipped // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingProfileState].
extension OnboardingProfileStatePatterns on OnboardingProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingProfileState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MeasurementUnit unit,  ProfileGender? gender,  double? canonicalHeightCm,  double? canonicalWeightKg,  String heightInput,  String weightInput,  ProfileFieldError? heightError,  ProfileFieldError? weightError,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingProfileState() when $default != null:
return $default(_that.unit,_that.gender,_that.canonicalHeightCm,_that.canonicalWeightKg,_that.heightInput,_that.weightInput,_that.heightError,_that.weightError,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MeasurementUnit unit,  ProfileGender? gender,  double? canonicalHeightCm,  double? canonicalWeightKg,  String heightInput,  String weightInput,  ProfileFieldError? heightError,  ProfileFieldError? weightError,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _OnboardingProfileState():
return $default(_that.unit,_that.gender,_that.canonicalHeightCm,_that.canonicalWeightKg,_that.heightInput,_that.weightInput,_that.heightError,_that.weightError,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MeasurementUnit unit,  ProfileGender? gender,  double? canonicalHeightCm,  double? canonicalWeightKg,  String heightInput,  String weightInput,  ProfileFieldError? heightError,  ProfileFieldError? weightError,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingProfileState() when $default != null:
return $default(_that.unit,_that.gender,_that.canonicalHeightCm,_that.canonicalWeightKg,_that.heightInput,_that.weightInput,_that.heightError,_that.weightError,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingProfileState implements OnboardingProfileState {
  const _OnboardingProfileState({this.unit = MeasurementUnit.metric, this.gender, this.canonicalHeightCm, this.canonicalWeightKg, this.heightInput = '', this.weightInput = '', this.heightError, this.weightError, this.isSubmitting = false, this.isCompleted = false, this.isSkipped = false, this.errorMessage});
  

@override@JsonKey() final  MeasurementUnit unit;
@override final  ProfileGender? gender;
@override final  double? canonicalHeightCm;
@override final  double? canonicalWeightKg;
@override@JsonKey() final  String heightInput;
@override@JsonKey() final  String weightInput;
@override final  ProfileFieldError? heightError;
@override final  ProfileFieldError? weightError;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isCompleted;
@override@JsonKey() final  bool isSkipped;
@override final  String? errorMessage;

/// Create a copy of OnboardingProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingProfileStateCopyWith<_OnboardingProfileState> get copyWith => __$OnboardingProfileStateCopyWithImpl<_OnboardingProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingProfileState&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.canonicalHeightCm, canonicalHeightCm) || other.canonicalHeightCm == canonicalHeightCm)&&(identical(other.canonicalWeightKg, canonicalWeightKg) || other.canonicalWeightKg == canonicalWeightKg)&&(identical(other.heightInput, heightInput) || other.heightInput == heightInput)&&(identical(other.weightInput, weightInput) || other.weightInput == weightInput)&&(identical(other.heightError, heightError) || other.heightError == heightError)&&(identical(other.weightError, weightError) || other.weightError == weightError)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isSkipped, isSkipped) || other.isSkipped == isSkipped)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,unit,gender,canonicalHeightCm,canonicalWeightKg,heightInput,weightInput,heightError,weightError,isSubmitting,isCompleted,isSkipped,errorMessage);
}

@override
String toString() {
    return 'OnboardingProfileState(unit: $unit, gender: $gender, canonicalHeightCm: $canonicalHeightCm, canonicalWeightKg: $canonicalWeightKg, heightInput: $heightInput, weightInput: $weightInput, heightError: $heightError, weightError: $weightError, isSubmitting: $isSubmitting, isCompleted: $isCompleted, isSkipped: $isSkipped, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$OnboardingProfileStateCopyWith<$Res> implements $OnboardingProfileStateCopyWith<$Res> {
  factory _$OnboardingProfileStateCopyWith(_OnboardingProfileState value, $Res Function(_OnboardingProfileState) _then) = __$OnboardingProfileStateCopyWithImpl;
@override @useResult
$Res call({
 MeasurementUnit unit, ProfileGender? gender, double? canonicalHeightCm, double? canonicalWeightKg, String heightInput, String weightInput, ProfileFieldError? heightError, ProfileFieldError? weightError, bool isSubmitting, bool isCompleted, bool isSkipped, String? errorMessage
});




}
/// @nodoc
class __$OnboardingProfileStateCopyWithImpl<$Res>
    implements _$OnboardingProfileStateCopyWith<$Res> {
  __$OnboardingProfileStateCopyWithImpl(this._self, this._then);

  final _OnboardingProfileState _self;
  final $Res Function(_OnboardingProfileState) _then;

/// Create a copy of OnboardingProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unit = null,Object? gender = freezed,Object? canonicalHeightCm = freezed,Object? canonicalWeightKg = freezed,Object? heightInput = null,Object? weightInput = null,Object? heightError = freezed,Object? weightError = freezed,Object? isSubmitting = null,Object? isCompleted = null,Object? isSkipped = null,Object? errorMessage = freezed,}) {
  return _then(_OnboardingProfileState(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as ProfileGender?,canonicalHeightCm: freezed == canonicalHeightCm ? _self.canonicalHeightCm : canonicalHeightCm // ignore: cast_nullable_to_non_nullable
as double?,canonicalWeightKg: freezed == canonicalWeightKg ? _self.canonicalWeightKg : canonicalWeightKg // ignore: cast_nullable_to_non_nullable
as double?,heightInput: null == heightInput ? _self.heightInput : heightInput // ignore: cast_nullable_to_non_nullable
as String,weightInput: null == weightInput ? _self.weightInput : weightInput // ignore: cast_nullable_to_non_nullable
as String,heightError: freezed == heightError ? _self.heightError : heightError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,weightError: freezed == weightError ? _self.weightError : weightError // ignore: cast_nullable_to_non_nullable
as ProfileFieldError?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isSkipped: null == isSkipped ? _self.isSkipped : isSkipped // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
