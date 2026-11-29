// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'async_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AsyncState<T> {

 T get data; bool get isLoading; AppException? get error;
/// Create a copy of AsyncState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AsyncStateCopyWith<T, AsyncState<T>> get copyWith => _$AsyncStateCopyWithImpl<T, AsyncState<T>>(this as AsyncState<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AsyncState<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsyncState<T>&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as AsyncState<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data),_this.isLoading,_this.error);
}

@override
String toString() {
  final _this = this as AsyncState<T>;
  return 'AsyncState<$T>(data: ${_this.data}, isLoading: ${_this.isLoading}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $AsyncStateCopyWith<T,$Res>  {
  factory $AsyncStateCopyWith(AsyncState<T> value, $Res Function(AsyncState<T>) _then) = _$AsyncStateCopyWithImpl;
@useResult
$Res call({
 T data, bool isLoading, AppException? error
});




}
/// @nodoc
class _$AsyncStateCopyWithImpl<T,$Res>
    implements $AsyncStateCopyWith<T, $Res> {
  _$AsyncStateCopyWithImpl(this._self, this._then);

  final AsyncState<T> _self;
  final $Res Function(AsyncState<T>) _then;

/// Create a copy of AsyncState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? isLoading = null,Object? error = freezed,}) {
  return _then(AsyncState(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppException?,
  ));
}

}


/// Adds pattern-matching-related methods to [AsyncState].
extension AsyncStatePatterns<T> on AsyncState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AsyncState<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AsyncState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AsyncState<T> value)  $default,){
final _that = this;
switch (_that) {
case _AsyncState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AsyncState<T> value)?  $default,){
final _that = this;
switch (_that) {
case _AsyncState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T data,  bool isLoading,  AppException? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AsyncState() when $default != null:
return $default(_that.data,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T data,  bool isLoading,  AppException? error)  $default,) {final _that = this;
switch (_that) {
case _AsyncState():
return $default(_that.data,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T data,  bool isLoading,  AppException? error)?  $default,) {final _that = this;
switch (_that) {
case _AsyncState() when $default != null:
return $default(_that.data,_that.isLoading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _AsyncState<T> implements AsyncState<T> {
  const _AsyncState({required this.data, this.isLoading = false, this.error});
  

@override final  T data;
@override@JsonKey() final  bool isLoading;
@override final  AppException? error;

/// Create a copy of AsyncState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AsyncStateCopyWith<T, _AsyncState<T>> get copyWith => __$AsyncStateCopyWithImpl<T, _AsyncState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AsyncState<T>&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data),isLoading,error);
}

@override
String toString() {
    return 'AsyncState<$T>(data: $data, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AsyncStateCopyWith<T,$Res> implements $AsyncStateCopyWith<T, $Res> {
  factory _$AsyncStateCopyWith(_AsyncState<T> value, $Res Function(_AsyncState<T>) _then) = __$AsyncStateCopyWithImpl;
@override @useResult
$Res call({
 T data, bool isLoading, AppException? error
});




}
/// @nodoc
class __$AsyncStateCopyWithImpl<T,$Res>
    implements _$AsyncStateCopyWith<T, $Res> {
  __$AsyncStateCopyWithImpl(this._self, this._then);

  final _AsyncState<T> _self;
  final $Res Function(_AsyncState<T>) _then;

/// Create a copy of AsyncState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_AsyncState<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppException?,
  ));
}


}

// dart format on
