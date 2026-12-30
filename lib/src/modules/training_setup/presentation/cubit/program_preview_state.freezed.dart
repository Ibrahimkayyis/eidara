// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_preview_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgramPreviewState {

 RecommendedProgram get program; int get customizeSessionIndex; bool get isSubmitting; ProgramPreviewOutcome? get outcome; String? get errorMessage;
/// Create a copy of ProgramPreviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgramPreviewStateCopyWith<ProgramPreviewState> get copyWith => _$ProgramPreviewStateCopyWithImpl<ProgramPreviewState>(this as ProgramPreviewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgramPreviewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgramPreviewState&&(identical(other.program, _this.program) || other.program == _this.program)&&(identical(other.customizeSessionIndex, _this.customizeSessionIndex) || other.customizeSessionIndex == _this.customizeSessionIndex)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ProgramPreviewState;
  return Object.hash(runtimeType,_this.program,_this.customizeSessionIndex,_this.isSubmitting,_this.outcome,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ProgramPreviewState;
  return 'ProgramPreviewState(program: ${_this.program}, customizeSessionIndex: ${_this.customizeSessionIndex}, isSubmitting: ${_this.isSubmitting}, outcome: ${_this.outcome}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ProgramPreviewStateCopyWith<$Res>  {
  factory $ProgramPreviewStateCopyWith(ProgramPreviewState value, $Res Function(ProgramPreviewState) _then) = _$ProgramPreviewStateCopyWithImpl;
@useResult
$Res call({
 RecommendedProgram program, int customizeSessionIndex, bool isSubmitting, ProgramPreviewOutcome? outcome, String? errorMessage
});




}
/// @nodoc
class _$ProgramPreviewStateCopyWithImpl<$Res>
    implements $ProgramPreviewStateCopyWith<$Res> {
  _$ProgramPreviewStateCopyWithImpl(this._self, this._then);

  final ProgramPreviewState _self;
  final $Res Function(ProgramPreviewState) _then;

/// Create a copy of ProgramPreviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? program = null,Object? customizeSessionIndex = null,Object? isSubmitting = null,Object? outcome = freezed,Object? errorMessage = freezed,}) {
  return _then(ProgramPreviewState(
program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as RecommendedProgram,customizeSessionIndex: null == customizeSessionIndex ? _self.customizeSessionIndex : customizeSessionIndex // ignore: cast_nullable_to_non_nullable
as int,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as ProgramPreviewOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgramPreviewState].
extension ProgramPreviewStatePatterns on ProgramPreviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgramPreviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgramPreviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgramPreviewState value)  $default,){
final _that = this;
switch (_that) {
case _ProgramPreviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgramPreviewState value)?  $default,){
final _that = this;
switch (_that) {
case _ProgramPreviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecommendedProgram program,  int customizeSessionIndex,  bool isSubmitting,  ProgramPreviewOutcome? outcome,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgramPreviewState() when $default != null:
return $default(_that.program,_that.customizeSessionIndex,_that.isSubmitting,_that.outcome,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecommendedProgram program,  int customizeSessionIndex,  bool isSubmitting,  ProgramPreviewOutcome? outcome,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ProgramPreviewState():
return $default(_that.program,_that.customizeSessionIndex,_that.isSubmitting,_that.outcome,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecommendedProgram program,  int customizeSessionIndex,  bool isSubmitting,  ProgramPreviewOutcome? outcome,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ProgramPreviewState() when $default != null:
return $default(_that.program,_that.customizeSessionIndex,_that.isSubmitting,_that.outcome,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ProgramPreviewState implements ProgramPreviewState {
  const _ProgramPreviewState({required this.program, this.customizeSessionIndex = 0, this.isSubmitting = false, this.outcome, this.errorMessage});
  

@override final  RecommendedProgram program;
@override@JsonKey() final  int customizeSessionIndex;
@override@JsonKey() final  bool isSubmitting;
@override final  ProgramPreviewOutcome? outcome;
@override final  String? errorMessage;

/// Create a copy of ProgramPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgramPreviewStateCopyWith<_ProgramPreviewState> get copyWith => __$ProgramPreviewStateCopyWithImpl<_ProgramPreviewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgramPreviewState&&(identical(other.program, program) || other.program == program)&&(identical(other.customizeSessionIndex, customizeSessionIndex) || other.customizeSessionIndex == customizeSessionIndex)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,program,customizeSessionIndex,isSubmitting,outcome,errorMessage);
}

@override
String toString() {
    return 'ProgramPreviewState(program: $program, customizeSessionIndex: $customizeSessionIndex, isSubmitting: $isSubmitting, outcome: $outcome, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ProgramPreviewStateCopyWith<$Res> implements $ProgramPreviewStateCopyWith<$Res> {
  factory _$ProgramPreviewStateCopyWith(_ProgramPreviewState value, $Res Function(_ProgramPreviewState) _then) = __$ProgramPreviewStateCopyWithImpl;
@override @useResult
$Res call({
 RecommendedProgram program, int customizeSessionIndex, bool isSubmitting, ProgramPreviewOutcome? outcome, String? errorMessage
});




}
/// @nodoc
class __$ProgramPreviewStateCopyWithImpl<$Res>
    implements _$ProgramPreviewStateCopyWith<$Res> {
  __$ProgramPreviewStateCopyWithImpl(this._self, this._then);

  final _ProgramPreviewState _self;
  final $Res Function(_ProgramPreviewState) _then;

/// Create a copy of ProgramPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? program = null,Object? customizeSessionIndex = null,Object? isSubmitting = null,Object? outcome = freezed,Object? errorMessage = freezed,}) {
  return _then(_ProgramPreviewState(
program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as RecommendedProgram,customizeSessionIndex: null == customizeSessionIndex ? _self.customizeSessionIndex : customizeSessionIndex // ignore: cast_nullable_to_non_nullable
as int,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as ProgramPreviewOutcome?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
