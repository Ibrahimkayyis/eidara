// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skeleton_workout_local_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SkeletonWorkoutLocalModel {

 String get id; int get schemaVersion; String get title; String get status; String get updatedAtUtc; String get syncStatus; List<SkeletonSetLocalModel> get sets; String? get notes;
/// Create a copy of SkeletonWorkoutLocalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkeletonWorkoutLocalModelCopyWith<SkeletonWorkoutLocalModel> get copyWith => _$SkeletonWorkoutLocalModelCopyWithImpl<SkeletonWorkoutLocalModel>(this as SkeletonWorkoutLocalModel, _$identity);

  /// Serializes this SkeletonWorkoutLocalModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SkeletonWorkoutLocalModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkeletonWorkoutLocalModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.updatedAtUtc, _this.updatedAtUtc) || other.updatedAtUtc == _this.updatedAtUtc)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus)&&const DeepCollectionEquality().equals(other.sets, _this.sets)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SkeletonWorkoutLocalModel;
  return Object.hash(runtimeType,_this.id,_this.schemaVersion,_this.title,_this.status,_this.updatedAtUtc,_this.syncStatus,const DeepCollectionEquality().hash(_this.sets),_this.notes);
}

@override
String toString() {
  final _this = this as SkeletonWorkoutLocalModel;
  return 'SkeletonWorkoutLocalModel(id: ${_this.id}, schemaVersion: ${_this.schemaVersion}, title: ${_this.title}, status: ${_this.status}, updatedAtUtc: ${_this.updatedAtUtc}, syncStatus: ${_this.syncStatus}, sets: ${_this.sets}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $SkeletonWorkoutLocalModelCopyWith<$Res>  {
  factory $SkeletonWorkoutLocalModelCopyWith(SkeletonWorkoutLocalModel value, $Res Function(SkeletonWorkoutLocalModel) _then) = _$SkeletonWorkoutLocalModelCopyWithImpl;
@useResult
$Res call({
 String id, int schemaVersion, String title, String status, String updatedAtUtc, String syncStatus, List<SkeletonSetLocalModel> sets, String? notes
});




}
/// @nodoc
class _$SkeletonWorkoutLocalModelCopyWithImpl<$Res>
    implements $SkeletonWorkoutLocalModelCopyWith<$Res> {
  _$SkeletonWorkoutLocalModelCopyWithImpl(this._self, this._then);

  final SkeletonWorkoutLocalModel _self;
  final $Res Function(SkeletonWorkoutLocalModel) _then;

/// Create a copy of SkeletonWorkoutLocalModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? schemaVersion = null,Object? title = null,Object? status = null,Object? updatedAtUtc = null,Object? syncStatus = null,Object? sets = null,Object? notes = freezed,}) {
  return _then(SkeletonWorkoutLocalModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,updatedAtUtc: null == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as String,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<SkeletonSetLocalModel>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SkeletonWorkoutLocalModel].
extension SkeletonWorkoutLocalModelPatterns on SkeletonWorkoutLocalModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkeletonWorkoutLocalModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkeletonWorkoutLocalModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkeletonWorkoutLocalModel value)  $default,){
final _that = this;
switch (_that) {
case _SkeletonWorkoutLocalModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkeletonWorkoutLocalModel value)?  $default,){
final _that = this;
switch (_that) {
case _SkeletonWorkoutLocalModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int schemaVersion,  String title,  String status,  String updatedAtUtc,  String syncStatus,  List<SkeletonSetLocalModel> sets,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkeletonWorkoutLocalModel() when $default != null:
return $default(_that.id,_that.schemaVersion,_that.title,_that.status,_that.updatedAtUtc,_that.syncStatus,_that.sets,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int schemaVersion,  String title,  String status,  String updatedAtUtc,  String syncStatus,  List<SkeletonSetLocalModel> sets,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _SkeletonWorkoutLocalModel():
return $default(_that.id,_that.schemaVersion,_that.title,_that.status,_that.updatedAtUtc,_that.syncStatus,_that.sets,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int schemaVersion,  String title,  String status,  String updatedAtUtc,  String syncStatus,  List<SkeletonSetLocalModel> sets,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _SkeletonWorkoutLocalModel() when $default != null:
return $default(_that.id,_that.schemaVersion,_that.title,_that.status,_that.updatedAtUtc,_that.syncStatus,_that.sets,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkeletonWorkoutLocalModel implements SkeletonWorkoutLocalModel {
  const _SkeletonWorkoutLocalModel({required this.id, required this.schemaVersion, required this.title, required this.status, required this.updatedAtUtc, required this.syncStatus, required  List<SkeletonSetLocalModel> sets, this.notes}): _sets = sets;
  factory _SkeletonWorkoutLocalModel.fromJson(Map<String, dynamic> json) => _$SkeletonWorkoutLocalModelFromJson(json);

@override final  String id;
@override final  int schemaVersion;
@override final  String title;
@override final  String status;
@override final  String updatedAtUtc;
@override final  String syncStatus;
 final  List<SkeletonSetLocalModel> _sets;
@override List<SkeletonSetLocalModel> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}

@override final  String? notes;

/// Create a copy of SkeletonWorkoutLocalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkeletonWorkoutLocalModelCopyWith<_SkeletonWorkoutLocalModel> get copyWith => __$SkeletonWorkoutLocalModelCopyWithImpl<_SkeletonWorkoutLocalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkeletonWorkoutLocalModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkeletonWorkoutLocalModel&&(identical(other.id, id) || other.id == id)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&const DeepCollectionEquality().equals(other.sets, _sets)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,schemaVersion,title,status,updatedAtUtc,syncStatus,const DeepCollectionEquality().hash(_sets),notes);
}

@override
String toString() {
    return 'SkeletonWorkoutLocalModel(id: $id, schemaVersion: $schemaVersion, title: $title, status: $status, updatedAtUtc: $updatedAtUtc, syncStatus: $syncStatus, sets: $sets, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$SkeletonWorkoutLocalModelCopyWith<$Res> implements $SkeletonWorkoutLocalModelCopyWith<$Res> {
  factory _$SkeletonWorkoutLocalModelCopyWith(_SkeletonWorkoutLocalModel value, $Res Function(_SkeletonWorkoutLocalModel) _then) = __$SkeletonWorkoutLocalModelCopyWithImpl;
@override @useResult
$Res call({
 String id, int schemaVersion, String title, String status, String updatedAtUtc, String syncStatus, List<SkeletonSetLocalModel> sets, String? notes
});




}
/// @nodoc
class __$SkeletonWorkoutLocalModelCopyWithImpl<$Res>
    implements _$SkeletonWorkoutLocalModelCopyWith<$Res> {
  __$SkeletonWorkoutLocalModelCopyWithImpl(this._self, this._then);

  final _SkeletonWorkoutLocalModel _self;
  final $Res Function(_SkeletonWorkoutLocalModel) _then;

/// Create a copy of SkeletonWorkoutLocalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? schemaVersion = null,Object? title = null,Object? status = null,Object? updatedAtUtc = null,Object? syncStatus = null,Object? sets = null,Object? notes = freezed,}) {
  return _then(_SkeletonWorkoutLocalModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,updatedAtUtc: null == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as String,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<SkeletonSetLocalModel>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SkeletonSetLocalModel {

 int get setNumber; double get weightKg; int get reps; bool get completed; bool get isWarmup;
/// Create a copy of SkeletonSetLocalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkeletonSetLocalModelCopyWith<SkeletonSetLocalModel> get copyWith => _$SkeletonSetLocalModelCopyWithImpl<SkeletonSetLocalModel>(this as SkeletonSetLocalModel, _$identity);

  /// Serializes this SkeletonSetLocalModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SkeletonSetLocalModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkeletonSetLocalModel&&(identical(other.setNumber, _this.setNumber) || other.setNumber == _this.setNumber)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.isWarmup, _this.isWarmup) || other.isWarmup == _this.isWarmup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SkeletonSetLocalModel;
  return Object.hash(runtimeType,_this.setNumber,_this.weightKg,_this.reps,_this.completed,_this.isWarmup);
}

@override
String toString() {
  final _this = this as SkeletonSetLocalModel;
  return 'SkeletonSetLocalModel(setNumber: ${_this.setNumber}, weightKg: ${_this.weightKg}, reps: ${_this.reps}, completed: ${_this.completed}, isWarmup: ${_this.isWarmup})';
}


}

/// @nodoc
abstract mixin class $SkeletonSetLocalModelCopyWith<$Res>  {
  factory $SkeletonSetLocalModelCopyWith(SkeletonSetLocalModel value, $Res Function(SkeletonSetLocalModel) _then) = _$SkeletonSetLocalModelCopyWithImpl;
@useResult
$Res call({
 int setNumber, double weightKg, int reps, bool completed, bool isWarmup
});




}
/// @nodoc
class _$SkeletonSetLocalModelCopyWithImpl<$Res>
    implements $SkeletonSetLocalModelCopyWith<$Res> {
  _$SkeletonSetLocalModelCopyWithImpl(this._self, this._then);

  final SkeletonSetLocalModel _self;
  final $Res Function(SkeletonSetLocalModel) _then;

/// Create a copy of SkeletonSetLocalModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? setNumber = null,Object? weightKg = null,Object? reps = null,Object? completed = null,Object? isWarmup = null,}) {
  return _then(SkeletonSetLocalModel(
setNumber: null == setNumber ? _self.setNumber : setNumber // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,isWarmup: null == isWarmup ? _self.isWarmup : isWarmup // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SkeletonSetLocalModel].
extension SkeletonSetLocalModelPatterns on SkeletonSetLocalModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkeletonSetLocalModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkeletonSetLocalModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkeletonSetLocalModel value)  $default,){
final _that = this;
switch (_that) {
case _SkeletonSetLocalModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkeletonSetLocalModel value)?  $default,){
final _that = this;
switch (_that) {
case _SkeletonSetLocalModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int setNumber,  double weightKg,  int reps,  bool completed,  bool isWarmup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkeletonSetLocalModel() when $default != null:
return $default(_that.setNumber,_that.weightKg,_that.reps,_that.completed,_that.isWarmup);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int setNumber,  double weightKg,  int reps,  bool completed,  bool isWarmup)  $default,) {final _that = this;
switch (_that) {
case _SkeletonSetLocalModel():
return $default(_that.setNumber,_that.weightKg,_that.reps,_that.completed,_that.isWarmup);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int setNumber,  double weightKg,  int reps,  bool completed,  bool isWarmup)?  $default,) {final _that = this;
switch (_that) {
case _SkeletonSetLocalModel() when $default != null:
return $default(_that.setNumber,_that.weightKg,_that.reps,_that.completed,_that.isWarmup);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkeletonSetLocalModel implements SkeletonSetLocalModel {
  const _SkeletonSetLocalModel({required this.setNumber, required this.weightKg, required this.reps, required this.completed, this.isWarmup = false});
  factory _SkeletonSetLocalModel.fromJson(Map<String, dynamic> json) => _$SkeletonSetLocalModelFromJson(json);

@override final  int setNumber;
@override final  double weightKg;
@override final  int reps;
@override final  bool completed;
@override@JsonKey() final  bool isWarmup;

/// Create a copy of SkeletonSetLocalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkeletonSetLocalModelCopyWith<_SkeletonSetLocalModel> get copyWith => __$SkeletonSetLocalModelCopyWithImpl<_SkeletonSetLocalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkeletonSetLocalModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkeletonSetLocalModel&&(identical(other.setNumber, setNumber) || other.setNumber == setNumber)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.isWarmup, isWarmup) || other.isWarmup == isWarmup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,setNumber,weightKg,reps,completed,isWarmup);
}

@override
String toString() {
    return 'SkeletonSetLocalModel(setNumber: $setNumber, weightKg: $weightKg, reps: $reps, completed: $completed, isWarmup: $isWarmup)';
}


}

/// @nodoc
abstract mixin class _$SkeletonSetLocalModelCopyWith<$Res> implements $SkeletonSetLocalModelCopyWith<$Res> {
  factory _$SkeletonSetLocalModelCopyWith(_SkeletonSetLocalModel value, $Res Function(_SkeletonSetLocalModel) _then) = __$SkeletonSetLocalModelCopyWithImpl;
@override @useResult
$Res call({
 int setNumber, double weightKg, int reps, bool completed, bool isWarmup
});




}
/// @nodoc
class __$SkeletonSetLocalModelCopyWithImpl<$Res>
    implements _$SkeletonSetLocalModelCopyWith<$Res> {
  __$SkeletonSetLocalModelCopyWithImpl(this._self, this._then);

  final _SkeletonSetLocalModel _self;
  final $Res Function(_SkeletonSetLocalModel) _then;

/// Create a copy of SkeletonSetLocalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? setNumber = null,Object? weightKg = null,Object? reps = null,Object? completed = null,Object? isWarmup = null,}) {
  return _then(_SkeletonSetLocalModel(
setNumber: null == setNumber ? _self.setNumber : setNumber // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,isWarmup: null == isWarmup ? _self.isWarmup : isWarmup // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
