// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_schedule_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeeklyScheduleState {

 int get weeklyTarget; List<TrainingWeekday> get selectedDays; TrainingGoal? get goal; ExperienceLevel? get level; bool get isSubmitting; bool get isCompleted; bool get isSkipped; String? get errorMessage;
/// Create a copy of WeeklyScheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyScheduleStateCopyWith<WeeklyScheduleState> get copyWith => _$WeeklyScheduleStateCopyWithImpl<WeeklyScheduleState>(this as WeeklyScheduleState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeeklyScheduleState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyScheduleState&&(identical(other.weeklyTarget, _this.weeklyTarget) || other.weeklyTarget == _this.weeklyTarget)&&const DeepCollectionEquality().equals(other.selectedDays, _this.selectedDays)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.isSkipped, _this.isSkipped) || other.isSkipped == _this.isSkipped)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as WeeklyScheduleState;
  return Object.hash(runtimeType,_this.weeklyTarget,const DeepCollectionEquality().hash(_this.selectedDays),_this.goal,_this.level,_this.isSubmitting,_this.isCompleted,_this.isSkipped,_this.errorMessage);
}

@override
String toString() {
  final _this = this as WeeklyScheduleState;
  return 'WeeklyScheduleState(weeklyTarget: ${_this.weeklyTarget}, selectedDays: ${_this.selectedDays}, goal: ${_this.goal}, level: ${_this.level}, isSubmitting: ${_this.isSubmitting}, isCompleted: ${_this.isCompleted}, isSkipped: ${_this.isSkipped}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $WeeklyScheduleStateCopyWith<$Res>  {
  factory $WeeklyScheduleStateCopyWith(WeeklyScheduleState value, $Res Function(WeeklyScheduleState) _then) = _$WeeklyScheduleStateCopyWithImpl;
@useResult
$Res call({
 int weeklyTarget, List<TrainingWeekday> selectedDays, TrainingGoal? goal, ExperienceLevel? level, bool isSubmitting, bool isCompleted, bool isSkipped, String? errorMessage
});




}
/// @nodoc
class _$WeeklyScheduleStateCopyWithImpl<$Res>
    implements $WeeklyScheduleStateCopyWith<$Res> {
  _$WeeklyScheduleStateCopyWithImpl(this._self, this._then);

  final WeeklyScheduleState _self;
  final $Res Function(WeeklyScheduleState) _then;

/// Create a copy of WeeklyScheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weeklyTarget = null,Object? selectedDays = null,Object? goal = freezed,Object? level = freezed,Object? isSubmitting = null,Object? isCompleted = null,Object? isSkipped = null,Object? errorMessage = freezed,}) {
  return _then(WeeklyScheduleState(
weeklyTarget: null == weeklyTarget ? _self.weeklyTarget : weeklyTarget // ignore: cast_nullable_to_non_nullable
as int,selectedDays: null == selectedDays ? _self.selectedDays : selectedDays // ignore: cast_nullable_to_non_nullable
as List<TrainingWeekday>,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as TrainingGoal?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as ExperienceLevel?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isSkipped: null == isSkipped ? _self.isSkipped : isSkipped // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WeeklyScheduleState].
extension WeeklyScheduleStatePatterns on WeeklyScheduleState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyScheduleState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyScheduleState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyScheduleState value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyScheduleState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyScheduleState value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyScheduleState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int weeklyTarget,  List<TrainingWeekday> selectedDays,  TrainingGoal? goal,  ExperienceLevel? level,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyScheduleState() when $default != null:
return $default(_that.weeklyTarget,_that.selectedDays,_that.goal,_that.level,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int weeklyTarget,  List<TrainingWeekday> selectedDays,  TrainingGoal? goal,  ExperienceLevel? level,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _WeeklyScheduleState():
return $default(_that.weeklyTarget,_that.selectedDays,_that.goal,_that.level,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int weeklyTarget,  List<TrainingWeekday> selectedDays,  TrainingGoal? goal,  ExperienceLevel? level,  bool isSubmitting,  bool isCompleted,  bool isSkipped,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyScheduleState() when $default != null:
return $default(_that.weeklyTarget,_that.selectedDays,_that.goal,_that.level,_that.isSubmitting,_that.isCompleted,_that.isSkipped,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _WeeklyScheduleState implements WeeklyScheduleState {
  const _WeeklyScheduleState({this.weeklyTarget = WeeklySchedule.defaultDays,  List<TrainingWeekday> selectedDays = const [TrainingWeekday.monday, TrainingWeekday.wednesday, TrainingWeekday.friday], this.goal, this.level, this.isSubmitting = false, this.isCompleted = false, this.isSkipped = false, this.errorMessage}): _selectedDays = selectedDays;
  

@override@JsonKey() final  int weeklyTarget;
 final  List<TrainingWeekday> _selectedDays;
@override@JsonKey() List<TrainingWeekday> get selectedDays {
  if (_selectedDays is EqualUnmodifiableListView) return _selectedDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedDays);
}

@override final  TrainingGoal? goal;
@override final  ExperienceLevel? level;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isCompleted;
@override@JsonKey() final  bool isSkipped;
@override final  String? errorMessage;

/// Create a copy of WeeklyScheduleState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyScheduleStateCopyWith<_WeeklyScheduleState> get copyWith => __$WeeklyScheduleStateCopyWithImpl<_WeeklyScheduleState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyScheduleState&&(identical(other.weeklyTarget, weeklyTarget) || other.weeklyTarget == weeklyTarget)&&const DeepCollectionEquality().equals(other.selectedDays, _selectedDays)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.level, level) || other.level == level)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isSkipped, isSkipped) || other.isSkipped == isSkipped)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weeklyTarget,const DeepCollectionEquality().hash(_selectedDays),goal,level,isSubmitting,isCompleted,isSkipped,errorMessage);
}

@override
String toString() {
    return 'WeeklyScheduleState(weeklyTarget: $weeklyTarget, selectedDays: $selectedDays, goal: $goal, level: $level, isSubmitting: $isSubmitting, isCompleted: $isCompleted, isSkipped: $isSkipped, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$WeeklyScheduleStateCopyWith<$Res> implements $WeeklyScheduleStateCopyWith<$Res> {
  factory _$WeeklyScheduleStateCopyWith(_WeeklyScheduleState value, $Res Function(_WeeklyScheduleState) _then) = __$WeeklyScheduleStateCopyWithImpl;
@override @useResult
$Res call({
 int weeklyTarget, List<TrainingWeekday> selectedDays, TrainingGoal? goal, ExperienceLevel? level, bool isSubmitting, bool isCompleted, bool isSkipped, String? errorMessage
});




}
/// @nodoc
class __$WeeklyScheduleStateCopyWithImpl<$Res>
    implements _$WeeklyScheduleStateCopyWith<$Res> {
  __$WeeklyScheduleStateCopyWithImpl(this._self, this._then);

  final _WeeklyScheduleState _self;
  final $Res Function(_WeeklyScheduleState) _then;

/// Create a copy of WeeklyScheduleState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weeklyTarget = null,Object? selectedDays = null,Object? goal = freezed,Object? level = freezed,Object? isSubmitting = null,Object? isCompleted = null,Object? isSkipped = null,Object? errorMessage = freezed,}) {
  return _then(_WeeklyScheduleState(
weeklyTarget: null == weeklyTarget ? _self.weeklyTarget : weeklyTarget // ignore: cast_nullable_to_non_nullable
as int,selectedDays: null == selectedDays ? _self._selectedDays : selectedDays // ignore: cast_nullable_to_non_nullable
as List<TrainingWeekday>,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as TrainingGoal?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as ExperienceLevel?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isSkipped: null == isSkipped ? _self.isSkipped : isSkipped // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
