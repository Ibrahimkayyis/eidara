// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_builder_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgramBuilderState {

 CustomProgramDraft get draft; int get selectedSessionIndex; bool get isEditingName; bool get isSubmitting; bool get isSaved; String? get errorMessage;
/// Create a copy of ProgramBuilderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgramBuilderStateCopyWith<ProgramBuilderState> get copyWith => _$ProgramBuilderStateCopyWithImpl<ProgramBuilderState>(this as ProgramBuilderState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgramBuilderState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgramBuilderState&&(identical(other.draft, _this.draft) || other.draft == _this.draft)&&(identical(other.selectedSessionIndex, _this.selectedSessionIndex) || other.selectedSessionIndex == _this.selectedSessionIndex)&&(identical(other.isEditingName, _this.isEditingName) || other.isEditingName == _this.isEditingName)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.isSaved, _this.isSaved) || other.isSaved == _this.isSaved)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ProgramBuilderState;
  return Object.hash(runtimeType,_this.draft,_this.selectedSessionIndex,_this.isEditingName,_this.isSubmitting,_this.isSaved,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ProgramBuilderState;
  return 'ProgramBuilderState(draft: ${_this.draft}, selectedSessionIndex: ${_this.selectedSessionIndex}, isEditingName: ${_this.isEditingName}, isSubmitting: ${_this.isSubmitting}, isSaved: ${_this.isSaved}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ProgramBuilderStateCopyWith<$Res>  {
  factory $ProgramBuilderStateCopyWith(ProgramBuilderState value, $Res Function(ProgramBuilderState) _then) = _$ProgramBuilderStateCopyWithImpl;
@useResult
$Res call({
 CustomProgramDraft draft, int selectedSessionIndex, bool isEditingName, bool isSubmitting, bool isSaved, String? errorMessage
});




}
/// @nodoc
class _$ProgramBuilderStateCopyWithImpl<$Res>
    implements $ProgramBuilderStateCopyWith<$Res> {
  _$ProgramBuilderStateCopyWithImpl(this._self, this._then);

  final ProgramBuilderState _self;
  final $Res Function(ProgramBuilderState) _then;

/// Create a copy of ProgramBuilderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? selectedSessionIndex = null,Object? isEditingName = null,Object? isSubmitting = null,Object? isSaved = null,Object? errorMessage = freezed,}) {
  return _then(ProgramBuilderState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as CustomProgramDraft,selectedSessionIndex: null == selectedSessionIndex ? _self.selectedSessionIndex : selectedSessionIndex // ignore: cast_nullable_to_non_nullable
as int,isEditingName: null == isEditingName ? _self.isEditingName : isEditingName // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgramBuilderState].
extension ProgramBuilderStatePatterns on ProgramBuilderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgramBuilderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgramBuilderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgramBuilderState value)  $default,){
final _that = this;
switch (_that) {
case _ProgramBuilderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgramBuilderState value)?  $default,){
final _that = this;
switch (_that) {
case _ProgramBuilderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CustomProgramDraft draft,  int selectedSessionIndex,  bool isEditingName,  bool isSubmitting,  bool isSaved,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgramBuilderState() when $default != null:
return $default(_that.draft,_that.selectedSessionIndex,_that.isEditingName,_that.isSubmitting,_that.isSaved,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CustomProgramDraft draft,  int selectedSessionIndex,  bool isEditingName,  bool isSubmitting,  bool isSaved,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ProgramBuilderState():
return $default(_that.draft,_that.selectedSessionIndex,_that.isEditingName,_that.isSubmitting,_that.isSaved,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CustomProgramDraft draft,  int selectedSessionIndex,  bool isEditingName,  bool isSubmitting,  bool isSaved,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ProgramBuilderState() when $default != null:
return $default(_that.draft,_that.selectedSessionIndex,_that.isEditingName,_that.isSubmitting,_that.isSaved,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ProgramBuilderState implements ProgramBuilderState {
  const _ProgramBuilderState({required this.draft, this.selectedSessionIndex = 0, this.isEditingName = false, this.isSubmitting = false, this.isSaved = false, this.errorMessage});
  

@override final  CustomProgramDraft draft;
@override@JsonKey() final  int selectedSessionIndex;
@override@JsonKey() final  bool isEditingName;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isSaved;
@override final  String? errorMessage;

/// Create a copy of ProgramBuilderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgramBuilderStateCopyWith<_ProgramBuilderState> get copyWith => __$ProgramBuilderStateCopyWithImpl<_ProgramBuilderState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgramBuilderState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.selectedSessionIndex, selectedSessionIndex) || other.selectedSessionIndex == selectedSessionIndex)&&(identical(other.isEditingName, isEditingName) || other.isEditingName == isEditingName)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,selectedSessionIndex,isEditingName,isSubmitting,isSaved,errorMessage);
}

@override
String toString() {
    return 'ProgramBuilderState(draft: $draft, selectedSessionIndex: $selectedSessionIndex, isEditingName: $isEditingName, isSubmitting: $isSubmitting, isSaved: $isSaved, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ProgramBuilderStateCopyWith<$Res> implements $ProgramBuilderStateCopyWith<$Res> {
  factory _$ProgramBuilderStateCopyWith(_ProgramBuilderState value, $Res Function(_ProgramBuilderState) _then) = __$ProgramBuilderStateCopyWithImpl;
@override @useResult
$Res call({
 CustomProgramDraft draft, int selectedSessionIndex, bool isEditingName, bool isSubmitting, bool isSaved, String? errorMessage
});




}
/// @nodoc
class __$ProgramBuilderStateCopyWithImpl<$Res>
    implements _$ProgramBuilderStateCopyWith<$Res> {
  __$ProgramBuilderStateCopyWithImpl(this._self, this._then);

  final _ProgramBuilderState _self;
  final $Res Function(_ProgramBuilderState) _then;

/// Create a copy of ProgramBuilderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? selectedSessionIndex = null,Object? isEditingName = null,Object? isSubmitting = null,Object? isSaved = null,Object? errorMessage = freezed,}) {
  return _then(_ProgramBuilderState(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as CustomProgramDraft,selectedSessionIndex: null == selectedSessionIndex ? _self.selectedSessionIndex : selectedSessionIndex // ignore: cast_nullable_to_non_nullable
as int,isEditingName: null == isEditingName ? _self.isEditingName : isEditingName // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
