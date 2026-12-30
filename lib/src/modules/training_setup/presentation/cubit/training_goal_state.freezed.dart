// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_goal_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingGoalState {

 TrainingGoal? get selectedGoal; bool get isSubmitting; bool get isCompleted; bool get isSkipped; String? get errorMessage;
/// Create a copy of TrainingGoalState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingGoalStateCopyWith<TrainingGoalState> get copyWith => _$TrainingGoalStateCopyWithImpl<TrainingGoalState>(this as TrainingGoalState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingGoalState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingGoalState&&(identical(other.selectedGoal, _this.selectedGoal) || other.selectedGoal == _this.selectedGoal)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.isSkipped, _this.isSkipped) || other.isSkipped == _this.isSkipped)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as TrainingGoalState;
  return Object.hash(runtimeType,_this.selectedGoal,_this.isSubmitting,_this.isCompleted,_this.isSkipped,_this.errorMessage);
}

@override
String toString() {
  final _this = this as TrainingGoalState;
  return 'TrainingGoalState(selectedGoal: ${_this.selectedGoal}, isSubmitting: ${_this.isSubmitting}, isCompleted: ${_this.isCompleted}, isSkipped: ${_this.isSkipped}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $TrainingGoalStateCopyWith<$Res>  {
  factory $TrainingGoalStateCopyWith(TrainingGoalState value, $Res Function(TrainingGoalState) _then) = _$TrainingGoalStateCopyWithImpl;
@useResult
$Res call({
 TrainingGoal? selectedGoal, bool isSubmitting, bool isCompleted, bool isSkipped, String? errorMessage
});




}
/// @nodoc
class _$TrainingGoalStateCopyWithImpl<$Res>
    implements $TrainingGoalStateCopyWith<$Res> {
  _$TrainingGoalStateCopyWithImpl(this._self, this._then);

  final TrainingGoalState _self;
  final $Res Function(TrainingGoalState) _then;

/// Create a copy of TrainingGoalState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedGoal = freezed,Object? isSubmitting = null,Object? isCompleted = null,Object? isSkipped = null,Object? errorMessage = freezed,}) {
  return _then(TrainingGoalState(
selectedGoal: freezed == selectedGoal ? _self.selectedGoal : selectedGoal // ignore: cast_nullable_to_non_nullable
as TrainingGoal?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isSkipped: null == isSkipped ? _self.isSkipped : isSkipped // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingGoalState].
extension TrainingGoalStatePatterns on TrainingGoalState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingGoalState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingGoalState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingGoalState value)  $default,){
final _that = this;
switch (_that) {
case _TrainingGoalState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingGoalState value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingGoalState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrainingGoal? selectedGoal,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingGoalState() when $default != null:
return $default(_that.selectedGoal,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrainingGoal? selectedGoal,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _TrainingGoalState():
return $default(_that.selectedGoal,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrainingGoal? selectedGoal,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _TrainingGoalState() when $default != null:
return $default(_that.selectedGoal,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingGoalState implements TrainingGoalState {
  const _TrainingGoalState({this.selectedGoal, this.isSubmitting = false, this.isCompleted = false, this.isSkipped = false, this.errorMessage});
  

@override final  TrainingGoal? selectedGoal;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isCompleted;
@override@JsonKey() final  bool isSkipped;
@override final  String? errorMessage;

/// Create a copy of TrainingGoalState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingGoalStateCopyWith<_TrainingGoalState> get copyWith => __$TrainingGoalStateCopyWithImpl<_TrainingGoalState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingGoalState&&(identical(other.selectedGoal, selectedGoal) || other.selectedGoal == selectedGoal)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isSkipped, isSkipped) || other.isSkipped == isSkipped)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedGoal,isSubmitting,isCompleted,isSkipped,errorMessage);
}

@override
String toString() {
    return 'TrainingGoalState(selectedGoal: $selectedGoal, isSubmitting: $isSubmitting, isCompleted: $isCompleted, isSkipped: $isSkipped, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$TrainingGoalStateCopyWith<$Res> implements $TrainingGoalStateCopyWith<$Res> {
  factory _$TrainingGoalStateCopyWith(_TrainingGoalState value, $Res Function(_TrainingGoalState) _then) = __$TrainingGoalStateCopyWithImpl;
@override @useResult
$Res call({
 TrainingGoal? selectedGoal, bool isSubmitting, bool isCompleted, bool isSkipped, String? errorMessage
});




}
/// @nodoc
class __$TrainingGoalStateCopyWithImpl<$Res>
    implements _$TrainingGoalStateCopyWith<$Res> {
  __$TrainingGoalStateCopyWithImpl(this._self, this._then);

  final _TrainingGoalState _self;
  final $Res Function(_TrainingGoalState) _then;

/// Create a copy of TrainingGoalState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedGoal = freezed,Object? isSubmitting = null,Object? isCompleted = null,Object? isSkipped = null,Object? errorMessage = freezed,}) {
  return _then(_TrainingGoalState(
selectedGoal: freezed == selectedGoal ? _self.selectedGoal : selectedGoal // ignore: cast_nullable_to_non_nullable
as TrainingGoal?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isSkipped: null == isSkipped ? _self.isSkipped : isSkipped // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
