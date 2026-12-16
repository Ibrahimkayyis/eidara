// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SplashState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SplashState()';
}


}

/// @nodoc
class $SplashStateCopyWith<$Res>  {
$SplashStateCopyWith(SplashState _, $Res Function(SplashState) __);
}


/// Adds pattern-matching-related methods to [SplashState].
extension SplashStatePatterns on SplashState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SplashLoading value)?  loading,TResult Function( SplashAuthenticated value)?  authenticated,TResult Function( SplashUnauthenticated value)?  unauthenticated,TResult Function( SplashFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SplashLoading() when loading != null:
return loading(_that);case SplashAuthenticated() when authenticated != null:
return authenticated(_that);case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SplashFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SplashLoading value)  loading,required TResult Function( SplashAuthenticated value)  authenticated,required TResult Function( SplashUnauthenticated value)  unauthenticated,required TResult Function( SplashFailure value)  failure,}){
final _that = this;
switch (_that) {
case SplashLoading():
return loading(_that);case SplashAuthenticated():
return authenticated(_that);case SplashUnauthenticated():
return unauthenticated(_that);case SplashFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SplashLoading value)?  loading,TResult? Function( SplashAuthenticated value)?  authenticated,TResult? Function( SplashUnauthenticated value)?  unauthenticated,TResult? Function( SplashFailure value)?  failure,}){
final _that = this;
switch (_that) {
case SplashLoading() when loading != null:
return loading(_that);case SplashAuthenticated() when authenticated != null:
return authenticated(_that);case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SplashFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AuthUser user)?  authenticated,TResult Function()?  unauthenticated,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SplashLoading() when loading != null:
return loading();case SplashAuthenticated() when authenticated != null:
return authenticated(_that.user);case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated();case SplashFailure() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AuthUser user)  authenticated,required TResult Function()  unauthenticated,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case SplashLoading():
return loading();case SplashAuthenticated():
return authenticated(_that.user);case SplashUnauthenticated():
return unauthenticated();case SplashFailure():
return failure(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AuthUser user)?  authenticated,TResult? Function()?  unauthenticated,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case SplashLoading() when loading != null:
return loading();case SplashAuthenticated() when authenticated != null:
return authenticated(_that.user);case SplashUnauthenticated() when unauthenticated != null:
return unauthenticated();case SplashFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SplashLoading implements SplashState {
  const SplashLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SplashState.loading()';
}


}




/// @nodoc


class SplashAuthenticated implements SplashState {
  const SplashAuthenticated(this.user);
  

 final  AuthUser user;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashAuthenticatedCopyWith<SplashAuthenticated> get copyWith => _$SplashAuthenticatedCopyWithImpl<SplashAuthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashAuthenticated&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'SplashState.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class $SplashAuthenticatedCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashAuthenticatedCopyWith(SplashAuthenticated value, $Res Function(SplashAuthenticated) _then) = _$SplashAuthenticatedCopyWithImpl;
@useResult
$Res call({
 AuthUser user
});




}
/// @nodoc
class _$SplashAuthenticatedCopyWithImpl<$Res>
    implements $SplashAuthenticatedCopyWith<$Res> {
  _$SplashAuthenticatedCopyWithImpl(this._self, this._then);

  final SplashAuthenticated _self;
  final $Res Function(SplashAuthenticated) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(SplashAuthenticated(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,
  ));
}


}

/// @nodoc


class SplashUnauthenticated implements SplashState {
  const SplashUnauthenticated();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashUnauthenticated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SplashState.unauthenticated()';
}


}




/// @nodoc


class SplashFailure implements SplashState {
  const SplashFailure(this.message);
  

 final  String message;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashFailureCopyWith<SplashFailure> get copyWith => _$SplashFailureCopyWithImpl<SplashFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'SplashState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $SplashFailureCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashFailureCopyWith(SplashFailure value, $Res Function(SplashFailure) _then) = _$SplashFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$SplashFailureCopyWithImpl<$Res>
    implements $SplashFailureCopyWith<$Res> {
  _$SplashFailureCopyWithImpl(this._self, this._then);

  final SplashFailure _self;
  final $Res Function(SplashFailure) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(SplashFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
