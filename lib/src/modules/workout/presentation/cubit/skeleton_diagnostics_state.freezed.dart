// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skeleton_diagnostics_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SkeletonDiagnosticsState {

 bool get showShimmer; int get hiveRecordCount; String? get latestHiveId; String? get firestoreStatus; DateTime? get restEndsAtUtc; int get remainingSeconds; bool get notificationPermissionDenied; String? get feedbackMessage; bool get isBusy;
/// Create a copy of SkeletonDiagnosticsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkeletonDiagnosticsStateCopyWith<SkeletonDiagnosticsState> get copyWith => _$SkeletonDiagnosticsStateCopyWithImpl<SkeletonDiagnosticsState>(this as SkeletonDiagnosticsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SkeletonDiagnosticsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkeletonDiagnosticsState&&(identical(other.showShimmer, _this.showShimmer) || other.showShimmer == _this.showShimmer)&&(identical(other.hiveRecordCount, _this.hiveRecordCount) || other.hiveRecordCount == _this.hiveRecordCount)&&(identical(other.latestHiveId, _this.latestHiveId) || other.latestHiveId == _this.latestHiveId)&&(identical(other.firestoreStatus, _this.firestoreStatus) || other.firestoreStatus == _this.firestoreStatus)&&(identical(other.restEndsAtUtc, _this.restEndsAtUtc) || other.restEndsAtUtc == _this.restEndsAtUtc)&&(identical(other.remainingSeconds, _this.remainingSeconds) || other.remainingSeconds == _this.remainingSeconds)&&(identical(other.notificationPermissionDenied, _this.notificationPermissionDenied) || other.notificationPermissionDenied == _this.notificationPermissionDenied)&&(identical(other.feedbackMessage, _this.feedbackMessage) || other.feedbackMessage == _this.feedbackMessage)&&(identical(other.isBusy, _this.isBusy) || other.isBusy == _this.isBusy));
}


@override
int get hashCode {
  final _this = this as SkeletonDiagnosticsState;
  return Object.hash(runtimeType,_this.showShimmer,_this.hiveRecordCount,_this.latestHiveId,_this.firestoreStatus,_this.restEndsAtUtc,_this.remainingSeconds,_this.notificationPermissionDenied,_this.feedbackMessage,_this.isBusy);
}

@override
String toString() {
  final _this = this as SkeletonDiagnosticsState;
  return 'SkeletonDiagnosticsState(showShimmer: ${_this.showShimmer}, hiveRecordCount: ${_this.hiveRecordCount}, latestHiveId: ${_this.latestHiveId}, firestoreStatus: ${_this.firestoreStatus}, restEndsAtUtc: ${_this.restEndsAtUtc}, remainingSeconds: ${_this.remainingSeconds}, notificationPermissionDenied: ${_this.notificationPermissionDenied}, feedbackMessage: ${_this.feedbackMessage}, isBusy: ${_this.isBusy})';
}


}

/// @nodoc
abstract mixin class $SkeletonDiagnosticsStateCopyWith<$Res>  {
  factory $SkeletonDiagnosticsStateCopyWith(SkeletonDiagnosticsState value, $Res Function(SkeletonDiagnosticsState) _then) = _$SkeletonDiagnosticsStateCopyWithImpl;
@useResult
$Res call({
 bool showShimmer, int hiveRecordCount, String? latestHiveId, String? firestoreStatus, DateTime? restEndsAtUtc, int remainingSeconds, bool notificationPermissionDenied, String? feedbackMessage, bool isBusy
});




}
/// @nodoc
class _$SkeletonDiagnosticsStateCopyWithImpl<$Res>
    implements $SkeletonDiagnosticsStateCopyWith<$Res> {
  _$SkeletonDiagnosticsStateCopyWithImpl(this._self, this._then);

  final SkeletonDiagnosticsState _self;
  final $Res Function(SkeletonDiagnosticsState) _then;

/// Create a copy of SkeletonDiagnosticsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showShimmer = null,Object? hiveRecordCount = null,Object? latestHiveId = freezed,Object? firestoreStatus = freezed,Object? restEndsAtUtc = freezed,Object? remainingSeconds = null,Object? notificationPermissionDenied = null,Object? feedbackMessage = freezed,Object? isBusy = null,}) {
  return _then(SkeletonDiagnosticsState(
showShimmer: null == showShimmer ? _self.showShimmer : showShimmer // ignore: cast_nullable_to_non_nullable
as bool,hiveRecordCount: null == hiveRecordCount ? _self.hiveRecordCount : hiveRecordCount // ignore: cast_nullable_to_non_nullable
as int,latestHiveId: freezed == latestHiveId ? _self.latestHiveId : latestHiveId // ignore: cast_nullable_to_non_nullable
as String?,firestoreStatus: freezed == firestoreStatus ? _self.firestoreStatus : firestoreStatus // ignore: cast_nullable_to_non_nullable
as String?,restEndsAtUtc: freezed == restEndsAtUtc ? _self.restEndsAtUtc : restEndsAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,notificationPermissionDenied: null == notificationPermissionDenied ? _self.notificationPermissionDenied : notificationPermissionDenied // ignore: cast_nullable_to_non_nullable
as bool,feedbackMessage: freezed == feedbackMessage ? _self.feedbackMessage : feedbackMessage // ignore: cast_nullable_to_non_nullable
as String?,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SkeletonDiagnosticsState].
extension SkeletonDiagnosticsStatePatterns on SkeletonDiagnosticsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkeletonDiagnosticsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkeletonDiagnosticsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkeletonDiagnosticsState value)  $default,){
final _that = this;
switch (_that) {
case _SkeletonDiagnosticsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkeletonDiagnosticsState value)?  $default,){
final _that = this;
switch (_that) {
case _SkeletonDiagnosticsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool showShimmer,  int hiveRecordCount,  String? latestHiveId,  String? firestoreStatus,  DateTime? restEndsAtUtc,  int remainingSeconds,  bool notificationPermissionDenied,  String? feedbackMessage,  bool isBusy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkeletonDiagnosticsState() when $default != null:
return $default(_that.showShimmer,_that.hiveRecordCount,_that.latestHiveId,_that.firestoreStatus,_that.restEndsAtUtc,_that.remainingSeconds,_that.notificationPermissionDenied,_that.feedbackMessage,_that.isBusy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool showShimmer,  int hiveRecordCount,  String? latestHiveId,  String? firestoreStatus,  DateTime? restEndsAtUtc,  int remainingSeconds,  bool notificationPermissionDenied,  String? feedbackMessage,  bool isBusy)  $default,) {final _that = this;
switch (_that) {
case _SkeletonDiagnosticsState():
return $default(_that.showShimmer,_that.hiveRecordCount,_that.latestHiveId,_that.firestoreStatus,_that.restEndsAtUtc,_that.remainingSeconds,_that.notificationPermissionDenied,_that.feedbackMessage,_that.isBusy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool showShimmer,  int hiveRecordCount,  String? latestHiveId,  String? firestoreStatus,  DateTime? restEndsAtUtc,  int remainingSeconds,  bool notificationPermissionDenied,  String? feedbackMessage,  bool isBusy)?  $default,) {final _that = this;
switch (_that) {
case _SkeletonDiagnosticsState() when $default != null:
return $default(_that.showShimmer,_that.hiveRecordCount,_that.latestHiveId,_that.firestoreStatus,_that.restEndsAtUtc,_that.remainingSeconds,_that.notificationPermissionDenied,_that.feedbackMessage,_that.isBusy);case _:
  return null;

}
}

}

/// @nodoc


class _SkeletonDiagnosticsState implements SkeletonDiagnosticsState {
  const _SkeletonDiagnosticsState({this.showShimmer = false, this.hiveRecordCount = 0, this.latestHiveId, this.firestoreStatus, this.restEndsAtUtc, this.remainingSeconds = 0, this.notificationPermissionDenied = false, this.feedbackMessage, this.isBusy = false});
  

@override@JsonKey() final  bool showShimmer;
@override@JsonKey() final  int hiveRecordCount;
@override final  String? latestHiveId;
@override final  String? firestoreStatus;
@override final  DateTime? restEndsAtUtc;
@override@JsonKey() final  int remainingSeconds;
@override@JsonKey() final  bool notificationPermissionDenied;
@override final  String? feedbackMessage;
@override@JsonKey() final  bool isBusy;

/// Create a copy of SkeletonDiagnosticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkeletonDiagnosticsStateCopyWith<_SkeletonDiagnosticsState> get copyWith => __$SkeletonDiagnosticsStateCopyWithImpl<_SkeletonDiagnosticsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkeletonDiagnosticsState&&(identical(other.showShimmer, showShimmer) || other.showShimmer == showShimmer)&&(identical(other.hiveRecordCount, hiveRecordCount) || other.hiveRecordCount == hiveRecordCount)&&(identical(other.latestHiveId, latestHiveId) || other.latestHiveId == latestHiveId)&&(identical(other.firestoreStatus, firestoreStatus) || other.firestoreStatus == firestoreStatus)&&(identical(other.restEndsAtUtc, restEndsAtUtc) || other.restEndsAtUtc == restEndsAtUtc)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.notificationPermissionDenied, notificationPermissionDenied) || other.notificationPermissionDenied == notificationPermissionDenied)&&(identical(other.feedbackMessage, feedbackMessage) || other.feedbackMessage == feedbackMessage)&&(identical(other.isBusy, isBusy) || other.isBusy == isBusy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,showShimmer,hiveRecordCount,latestHiveId,firestoreStatus,restEndsAtUtc,remainingSeconds,notificationPermissionDenied,feedbackMessage,isBusy);
}

@override
String toString() {
    return 'SkeletonDiagnosticsState(showShimmer: $showShimmer, hiveRecordCount: $hiveRecordCount, latestHiveId: $latestHiveId, firestoreStatus: $firestoreStatus, restEndsAtUtc: $restEndsAtUtc, remainingSeconds: $remainingSeconds, notificationPermissionDenied: $notificationPermissionDenied, feedbackMessage: $feedbackMessage, isBusy: $isBusy)';
}


}

/// @nodoc
abstract mixin class _$SkeletonDiagnosticsStateCopyWith<$Res> implements $SkeletonDiagnosticsStateCopyWith<$Res> {
  factory _$SkeletonDiagnosticsStateCopyWith(_SkeletonDiagnosticsState value, $Res Function(_SkeletonDiagnosticsState) _then) = __$SkeletonDiagnosticsStateCopyWithImpl;
@override @useResult
$Res call({
 bool showShimmer, int hiveRecordCount, String? latestHiveId, String? firestoreStatus, DateTime? restEndsAtUtc, int remainingSeconds, bool notificationPermissionDenied, String? feedbackMessage, bool isBusy
});




}
/// @nodoc
class __$SkeletonDiagnosticsStateCopyWithImpl<$Res>
    implements _$SkeletonDiagnosticsStateCopyWith<$Res> {
  __$SkeletonDiagnosticsStateCopyWithImpl(this._self, this._then);

  final _SkeletonDiagnosticsState _self;
  final $Res Function(_SkeletonDiagnosticsState) _then;

/// Create a copy of SkeletonDiagnosticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showShimmer = null,Object? hiveRecordCount = null,Object? latestHiveId = freezed,Object? firestoreStatus = freezed,Object? restEndsAtUtc = freezed,Object? remainingSeconds = null,Object? notificationPermissionDenied = null,Object? feedbackMessage = freezed,Object? isBusy = null,}) {
  return _then(_SkeletonDiagnosticsState(
showShimmer: null == showShimmer ? _self.showShimmer : showShimmer // ignore: cast_nullable_to_non_nullable
as bool,hiveRecordCount: null == hiveRecordCount ? _self.hiveRecordCount : hiveRecordCount // ignore: cast_nullable_to_non_nullable
as int,latestHiveId: freezed == latestHiveId ? _self.latestHiveId : latestHiveId // ignore: cast_nullable_to_non_nullable
as String?,firestoreStatus: freezed == firestoreStatus ? _self.firestoreStatus : firestoreStatus // ignore: cast_nullable_to_non_nullable
as String?,restEndsAtUtc: freezed == restEndsAtUtc ? _self.restEndsAtUtc : restEndsAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,notificationPermissionDenied: null == notificationPermissionDenied ? _self.notificationPermissionDenied : notificationPermissionDenied // ignore: cast_nullable_to_non_nullable
as bool,feedbackMessage: freezed == feedbackMessage ? _self.feedbackMessage : feedbackMessage // ignore: cast_nullable_to_non_nullable
as String?,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
