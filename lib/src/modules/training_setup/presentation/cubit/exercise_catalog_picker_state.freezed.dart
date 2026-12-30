// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_catalog_picker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExerciseCatalogPickerState {

 String get query; CatalogMuscleCategory get selectedCategory; ExerciseEquipment? get selectedEquipment; ExperienceLevel? get selectedLevel; ExerciseMovementFilter get selectedMovementType; Set<String> get existingExerciseIds; Set<String> get selectedExerciseIds; List<ProgramExercisePreview> get filteredExercises;
/// Create a copy of ExerciseCatalogPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseCatalogPickerStateCopyWith<ExerciseCatalogPickerState> get copyWith => _$ExerciseCatalogPickerStateCopyWithImpl<ExerciseCatalogPickerState>(this as ExerciseCatalogPickerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExerciseCatalogPickerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseCatalogPickerState&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&(identical(other.selectedEquipment, _this.selectedEquipment) || other.selectedEquipment == _this.selectedEquipment)&&(identical(other.selectedLevel, _this.selectedLevel) || other.selectedLevel == _this.selectedLevel)&&(identical(other.selectedMovementType, _this.selectedMovementType) || other.selectedMovementType == _this.selectedMovementType)&&const DeepCollectionEquality().equals(other.existingExerciseIds, _this.existingExerciseIds)&&const DeepCollectionEquality().equals(other.selectedExerciseIds, _this.selectedExerciseIds)&&const DeepCollectionEquality().equals(other.filteredExercises, _this.filteredExercises));
}


@override
int get hashCode {
  final _this = this as ExerciseCatalogPickerState;
  return Object.hash(runtimeType,_this.query,_this.selectedCategory,_this.selectedEquipment,_this.selectedLevel,_this.selectedMovementType,const DeepCollectionEquality().hash(_this.existingExerciseIds),const DeepCollectionEquality().hash(_this.selectedExerciseIds),const DeepCollectionEquality().hash(_this.filteredExercises));
}

@override
String toString() {
  final _this = this as ExerciseCatalogPickerState;
  return 'ExerciseCatalogPickerState(query: ${_this.query}, selectedCategory: ${_this.selectedCategory}, selectedEquipment: ${_this.selectedEquipment}, selectedLevel: ${_this.selectedLevel}, selectedMovementType: ${_this.selectedMovementType}, existingExerciseIds: ${_this.existingExerciseIds}, selectedExerciseIds: ${_this.selectedExerciseIds}, filteredExercises: ${_this.filteredExercises})';
}


}

/// @nodoc
abstract mixin class $ExerciseCatalogPickerStateCopyWith<$Res>  {
  factory $ExerciseCatalogPickerStateCopyWith(ExerciseCatalogPickerState value, $Res Function(ExerciseCatalogPickerState) _then) = _$ExerciseCatalogPickerStateCopyWithImpl;
@useResult
$Res call({
 String query, CatalogMuscleCategory selectedCategory, ExerciseEquipment? selectedEquipment, ExperienceLevel? selectedLevel, ExerciseMovementFilter selectedMovementType, Set<String> existingExerciseIds, Set<String> selectedExerciseIds, List<ProgramExercisePreview> filteredExercises
});




}
/// @nodoc
class _$ExerciseCatalogPickerStateCopyWithImpl<$Res>
    implements $ExerciseCatalogPickerStateCopyWith<$Res> {
  _$ExerciseCatalogPickerStateCopyWithImpl(this._self, this._then);

  final ExerciseCatalogPickerState _self;
  final $Res Function(ExerciseCatalogPickerState) _then;

/// Create a copy of ExerciseCatalogPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? selectedCategory = null,Object? selectedEquipment = freezed,Object? selectedLevel = freezed,Object? selectedMovementType = null,Object? existingExerciseIds = null,Object? selectedExerciseIds = null,Object? filteredExercises = null,}) {
  return _then(ExerciseCatalogPickerState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as CatalogMuscleCategory,selectedEquipment: freezed == selectedEquipment ? _self.selectedEquipment : selectedEquipment // ignore: cast_nullable_to_non_nullable
as ExerciseEquipment?,selectedLevel: freezed == selectedLevel ? _self.selectedLevel : selectedLevel // ignore: cast_nullable_to_non_nullable
as ExperienceLevel?,selectedMovementType: null == selectedMovementType ? _self.selectedMovementType : selectedMovementType // ignore: cast_nullable_to_non_nullable
as ExerciseMovementFilter,existingExerciseIds: null == existingExerciseIds ? _self.existingExerciseIds : existingExerciseIds // ignore: cast_nullable_to_non_nullable
as Set<String>,selectedExerciseIds: null == selectedExerciseIds ? _self.selectedExerciseIds : selectedExerciseIds // ignore: cast_nullable_to_non_nullable
as Set<String>,filteredExercises: null == filteredExercises ? _self.filteredExercises : filteredExercises // ignore: cast_nullable_to_non_nullable
as List<ProgramExercisePreview>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExerciseCatalogPickerState].
extension ExerciseCatalogPickerStatePatterns on ExerciseCatalogPickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExerciseCatalogPickerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExerciseCatalogPickerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExerciseCatalogPickerState value)  $default,){
final _that = this;
switch (_that) {
case _ExerciseCatalogPickerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExerciseCatalogPickerState value)?  $default,){
final _that = this;
switch (_that) {
case _ExerciseCatalogPickerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  CatalogMuscleCategory selectedCategory,  ExerciseEquipment? selectedEquipment,  ExperienceLevel? selectedLevel,  ExerciseMovementFilter selectedMovementType,  Set<String> existingExerciseIds,  Set<String> selectedExerciseIds,  List<ProgramExercisePreview> filteredExercises)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExerciseCatalogPickerState() when $default != null:
return $default(_that.query,_that.selectedCategory,_that.selectedEquipment,_that.selectedLevel,_that.selectedMovementType,_that.existingExerciseIds,_that.selectedExerciseIds,_that.filteredExercises);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  CatalogMuscleCategory selectedCategory,  ExerciseEquipment? selectedEquipment,  ExperienceLevel? selectedLevel,  ExerciseMovementFilter selectedMovementType,  Set<String> existingExerciseIds,  Set<String> selectedExerciseIds,  List<ProgramExercisePreview> filteredExercises)  $default,) {final _that = this;
switch (_that) {
case _ExerciseCatalogPickerState():
return $default(_that.query,_that.selectedCategory,_that.selectedEquipment,_that.selectedLevel,_that.selectedMovementType,_that.existingExerciseIds,_that.selectedExerciseIds,_that.filteredExercises);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  CatalogMuscleCategory selectedCategory,  ExerciseEquipment? selectedEquipment,  ExperienceLevel? selectedLevel,  ExerciseMovementFilter selectedMovementType,  Set<String> existingExerciseIds,  Set<String> selectedExerciseIds,  List<ProgramExercisePreview> filteredExercises)?  $default,) {final _that = this;
switch (_that) {
case _ExerciseCatalogPickerState() when $default != null:
return $default(_that.query,_that.selectedCategory,_that.selectedEquipment,_that.selectedLevel,_that.selectedMovementType,_that.existingExerciseIds,_that.selectedExerciseIds,_that.filteredExercises);case _:
  return null;

}
}

}

/// @nodoc


class _ExerciseCatalogPickerState implements ExerciseCatalogPickerState {
  const _ExerciseCatalogPickerState({this.query = '', this.selectedCategory = CatalogMuscleCategory.all, this.selectedEquipment, this.selectedLevel, this.selectedMovementType = ExerciseMovementFilter.all,  Set<String> existingExerciseIds = const <String>{},  Set<String> selectedExerciseIds = const <String>{},  List<ProgramExercisePreview> filteredExercises = const <ProgramExercisePreview>[]}): _existingExerciseIds = existingExerciseIds,_selectedExerciseIds = selectedExerciseIds,_filteredExercises = filteredExercises;
  

@override@JsonKey() final  String query;
@override@JsonKey() final  CatalogMuscleCategory selectedCategory;
@override final  ExerciseEquipment? selectedEquipment;
@override final  ExperienceLevel? selectedLevel;
@override@JsonKey() final  ExerciseMovementFilter selectedMovementType;
 final  Set<String> _existingExerciseIds;
@override@JsonKey() Set<String> get existingExerciseIds {
  if (_existingExerciseIds is EqualUnmodifiableSetView) return _existingExerciseIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_existingExerciseIds);
}

 final  Set<String> _selectedExerciseIds;
@override@JsonKey() Set<String> get selectedExerciseIds {
  if (_selectedExerciseIds is EqualUnmodifiableSetView) return _selectedExerciseIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedExerciseIds);
}

 final  List<ProgramExercisePreview> _filteredExercises;
@override@JsonKey() List<ProgramExercisePreview> get filteredExercises {
  if (_filteredExercises is EqualUnmodifiableListView) return _filteredExercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredExercises);
}


/// Create a copy of ExerciseCatalogPickerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseCatalogPickerStateCopyWith<_ExerciseCatalogPickerState> get copyWith => __$ExerciseCatalogPickerStateCopyWithImpl<_ExerciseCatalogPickerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExerciseCatalogPickerState&&(identical(other.query, query) || other.query == query)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.selectedEquipment, selectedEquipment) || other.selectedEquipment == selectedEquipment)&&(identical(other.selectedLevel, selectedLevel) || other.selectedLevel == selectedLevel)&&(identical(other.selectedMovementType, selectedMovementType) || other.selectedMovementType == selectedMovementType)&&const DeepCollectionEquality().equals(other.existingExerciseIds, _existingExerciseIds)&&const DeepCollectionEquality().equals(other.selectedExerciseIds, _selectedExerciseIds)&&const DeepCollectionEquality().equals(other.filteredExercises, _filteredExercises));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,selectedCategory,selectedEquipment,selectedLevel,selectedMovementType,const DeepCollectionEquality().hash(_existingExerciseIds),const DeepCollectionEquality().hash(_selectedExerciseIds),const DeepCollectionEquality().hash(_filteredExercises));
}

@override
String toString() {
    return 'ExerciseCatalogPickerState(query: $query, selectedCategory: $selectedCategory, selectedEquipment: $selectedEquipment, selectedLevel: $selectedLevel, selectedMovementType: $selectedMovementType, existingExerciseIds: $existingExerciseIds, selectedExerciseIds: $selectedExerciseIds, filteredExercises: $filteredExercises)';
}


}

/// @nodoc
abstract mixin class _$ExerciseCatalogPickerStateCopyWith<$Res> implements $ExerciseCatalogPickerStateCopyWith<$Res> {
  factory _$ExerciseCatalogPickerStateCopyWith(_ExerciseCatalogPickerState value, $Res Function(_ExerciseCatalogPickerState) _then) = __$ExerciseCatalogPickerStateCopyWithImpl;
@override @useResult
$Res call({
 String query, CatalogMuscleCategory selectedCategory, ExerciseEquipment? selectedEquipment, ExperienceLevel? selectedLevel, ExerciseMovementFilter selectedMovementType, Set<String> existingExerciseIds, Set<String> selectedExerciseIds, List<ProgramExercisePreview> filteredExercises
});




}
/// @nodoc
class __$ExerciseCatalogPickerStateCopyWithImpl<$Res>
    implements _$ExerciseCatalogPickerStateCopyWith<$Res> {
  __$ExerciseCatalogPickerStateCopyWithImpl(this._self, this._then);

  final _ExerciseCatalogPickerState _self;
  final $Res Function(_ExerciseCatalogPickerState) _then;

/// Create a copy of ExerciseCatalogPickerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? selectedCategory = null,Object? selectedEquipment = freezed,Object? selectedLevel = freezed,Object? selectedMovementType = null,Object? existingExerciseIds = null,Object? selectedExerciseIds = null,Object? filteredExercises = null,}) {
  return _then(_ExerciseCatalogPickerState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as CatalogMuscleCategory,selectedEquipment: freezed == selectedEquipment ? _self.selectedEquipment : selectedEquipment // ignore: cast_nullable_to_non_nullable
as ExerciseEquipment?,selectedLevel: freezed == selectedLevel ? _self.selectedLevel : selectedLevel // ignore: cast_nullable_to_non_nullable
as ExperienceLevel?,selectedMovementType: null == selectedMovementType ? _self.selectedMovementType : selectedMovementType // ignore: cast_nullable_to_non_nullable
as ExerciseMovementFilter,existingExerciseIds: null == existingExerciseIds ? _self._existingExerciseIds : existingExerciseIds // ignore: cast_nullable_to_non_nullable
as Set<String>,selectedExerciseIds: null == selectedExerciseIds ? _self._selectedExerciseIds : selectedExerciseIds // ignore: cast_nullable_to_non_nullable
as Set<String>,filteredExercises: null == filteredExercises ? _self._filteredExercises : filteredExercises // ignore: cast_nullable_to_non_nullable
as List<ProgramExercisePreview>,
  ));
}


}

// dart format on
