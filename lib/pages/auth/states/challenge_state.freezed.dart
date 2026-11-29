// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChallengeState {

 String get challengeId; String get confirmationNumber; DateTime? get expiresAt; ChallengeStep get step;
/// Create a copy of ChallengeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChallengeStateCopyWith<ChallengeState> get copyWith => _$ChallengeStateCopyWithImpl<ChallengeState>(this as ChallengeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChallengeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChallengeState&&(identical(other.challengeId, _this.challengeId) || other.challengeId == _this.challengeId)&&(identical(other.confirmationNumber, _this.confirmationNumber) || other.confirmationNumber == _this.confirmationNumber)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.step, _this.step) || other.step == _this.step));
}


@override
int get hashCode {
  final _this = this as ChallengeState;
  return Object.hash(runtimeType,_this.challengeId,_this.confirmationNumber,_this.expiresAt,_this.step);
}

@override
String toString() {
  final _this = this as ChallengeState;
  return 'ChallengeState(challengeId: ${_this.challengeId}, confirmationNumber: ${_this.confirmationNumber}, expiresAt: ${_this.expiresAt}, step: ${_this.step})';
}


}

/// @nodoc
abstract mixin class $ChallengeStateCopyWith<$Res>  {
  factory $ChallengeStateCopyWith(ChallengeState value, $Res Function(ChallengeState) _then) = _$ChallengeStateCopyWithImpl;
@useResult
$Res call({
 String challengeId, String confirmationNumber, DateTime? expiresAt, ChallengeStep step
});




}
/// @nodoc
class _$ChallengeStateCopyWithImpl<$Res>
    implements $ChallengeStateCopyWith<$Res> {
  _$ChallengeStateCopyWithImpl(this._self, this._then);

  final ChallengeState _self;
  final $Res Function(ChallengeState) _then;

/// Create a copy of ChallengeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? challengeId = null,Object? confirmationNumber = null,Object? expiresAt = freezed,Object? step = null,}) {
  return _then(ChallengeState(
challengeId: null == challengeId ? _self.challengeId : challengeId // ignore: cast_nullable_to_non_nullable
as String,confirmationNumber: null == confirmationNumber ? _self.confirmationNumber : confirmationNumber // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ChallengeStep,
  ));
}

}


/// Adds pattern-matching-related methods to [ChallengeState].
extension ChallengeStatePatterns on ChallengeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChallengeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChallengeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChallengeState value)  $default,){
final _that = this;
switch (_that) {
case _ChallengeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChallengeState value)?  $default,){
final _that = this;
switch (_that) {
case _ChallengeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String challengeId,  String confirmationNumber,  DateTime? expiresAt,  ChallengeStep step)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChallengeState() when $default != null:
return $default(_that.challengeId,_that.confirmationNumber,_that.expiresAt,_that.step);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String challengeId,  String confirmationNumber,  DateTime? expiresAt,  ChallengeStep step)  $default,) {final _that = this;
switch (_that) {
case _ChallengeState():
return $default(_that.challengeId,_that.confirmationNumber,_that.expiresAt,_that.step);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String challengeId,  String confirmationNumber,  DateTime? expiresAt,  ChallengeStep step)?  $default,) {final _that = this;
switch (_that) {
case _ChallengeState() when $default != null:
return $default(_that.challengeId,_that.confirmationNumber,_that.expiresAt,_that.step);case _:
  return null;

}
}

}

/// @nodoc


class _ChallengeState implements ChallengeState {
  const _ChallengeState({this.challengeId = '', this.confirmationNumber = '', this.expiresAt, this.step = ChallengeStep.idle});
  

@override@JsonKey() final  String challengeId;
@override@JsonKey() final  String confirmationNumber;
@override final  DateTime? expiresAt;
@override@JsonKey() final  ChallengeStep step;

/// Create a copy of ChallengeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChallengeStateCopyWith<_ChallengeState> get copyWith => __$ChallengeStateCopyWithImpl<_ChallengeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChallengeState&&(identical(other.challengeId, challengeId) || other.challengeId == challengeId)&&(identical(other.confirmationNumber, confirmationNumber) || other.confirmationNumber == confirmationNumber)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode {
    return Object.hash(runtimeType,challengeId,confirmationNumber,expiresAt,step);
}

@override
String toString() {
    return 'ChallengeState(challengeId: $challengeId, confirmationNumber: $confirmationNumber, expiresAt: $expiresAt, step: $step)';
}


}

/// @nodoc
abstract mixin class _$ChallengeStateCopyWith<$Res> implements $ChallengeStateCopyWith<$Res> {
  factory _$ChallengeStateCopyWith(_ChallengeState value, $Res Function(_ChallengeState) _then) = __$ChallengeStateCopyWithImpl;
@override @useResult
$Res call({
 String challengeId, String confirmationNumber, DateTime? expiresAt, ChallengeStep step
});




}
/// @nodoc
class __$ChallengeStateCopyWithImpl<$Res>
    implements _$ChallengeStateCopyWith<$Res> {
  __$ChallengeStateCopyWithImpl(this._self, this._then);

  final _ChallengeState _self;
  final $Res Function(_ChallengeState) _then;

/// Create a copy of ChallengeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? challengeId = null,Object? confirmationNumber = null,Object? expiresAt = freezed,Object? step = null,}) {
  return _then(_ChallengeState(
challengeId: null == challengeId ? _self.challengeId : challengeId // ignore: cast_nullable_to_non_nullable
as String,confirmationNumber: null == confirmationNumber ? _self.confirmationNumber : confirmationNumber // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ChallengeStep,
  ));
}


}

// dart format on
