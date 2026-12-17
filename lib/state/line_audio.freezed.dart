// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'line_audio.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LineAudioState {

 double get audioStart; double get audioEnd;
/// Create a copy of LineAudioState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineAudioStateCopyWith<LineAudioState> get copyWith => _$LineAudioStateCopyWithImpl<LineAudioState>(this as LineAudioState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LineAudioState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LineAudioState&&(identical(other.audioStart, _this.audioStart) || other.audioStart == _this.audioStart)&&(identical(other.audioEnd, _this.audioEnd) || other.audioEnd == _this.audioEnd));
}


@override
int get hashCode {
  final _this = this as LineAudioState;
  return Object.hash(runtimeType,_this.audioStart,_this.audioEnd);
}

@override
String toString() {
  final _this = this as LineAudioState;
  return 'LineAudioState(audioStart: ${_this.audioStart}, audioEnd: ${_this.audioEnd})';
}


}

/// @nodoc
abstract mixin class $LineAudioStateCopyWith<$Res>  {
  factory $LineAudioStateCopyWith(LineAudioState value, $Res Function(LineAudioState) _then) = _$LineAudioStateCopyWithImpl;
@useResult
$Res call({
 double audioStart, double audioEnd
});




}
/// @nodoc
class _$LineAudioStateCopyWithImpl<$Res>
    implements $LineAudioStateCopyWith<$Res> {
  _$LineAudioStateCopyWithImpl(this._self, this._then);

  final LineAudioState _self;
  final $Res Function(LineAudioState) _then;

/// Create a copy of LineAudioState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? audioStart = null,Object? audioEnd = null,}) {
  return _then(LineAudioState(

  ));
}

}


/// Adds pattern-matching-related methods to [LineAudioState].
extension LineAudioStatePatterns on LineAudioState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LineAudioState value)?  withValues,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LineAudioState() when withValues != null:
return withValues(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LineAudioState value)  withValues,}){
final _that = this;
switch (_that) {
case _LineAudioState():
return withValues(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LineAudioState value)?  withValues,}){
final _that = this;
switch (_that) {
case _LineAudioState() when withValues != null:
return withValues(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double audioStart,  double audioEnd)?  withValues,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LineAudioState() when withValues != null:
return withValues(_that.audioStart,_that.audioEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double audioStart,  double audioEnd)  withValues,}) {final _that = this;
switch (_that) {
case _LineAudioState():
return withValues(_that.audioStart,_that.audioEnd);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double audioStart,  double audioEnd)?  withValues,}) {final _that = this;
switch (_that) {
case _LineAudioState() when withValues != null:
return withValues(_that.audioStart,_that.audioEnd);case _:
  return null;

}
}

}

/// @nodoc


class _LineAudioState implements LineAudioState {
  const _LineAudioState({required this.audioStart, required this.audioEnd});
  

@override final  double audioStart;
@override final  double audioEnd;

/// Create a copy of LineAudioState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineAudioStateCopyWith<_LineAudioState> get copyWith => __$LineAudioStateCopyWithImpl<_LineAudioState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineAudioState&&(identical(other.audioStart, audioStart) || other.audioStart == audioStart)&&(identical(other.audioEnd, audioEnd) || other.audioEnd == audioEnd));
}


@override
int get hashCode {
    return Object.hash(runtimeType,audioStart,audioEnd);
}

@override
String toString() {
    return 'LineAudioState.withValues(audioStart: $audioStart, audioEnd: $audioEnd)';
}


}

/// @nodoc
abstract mixin class _$LineAudioStateCopyWith<$Res> implements $LineAudioStateCopyWith<$Res> {
  factory _$LineAudioStateCopyWith(_LineAudioState value, $Res Function(_LineAudioState) _then) = __$LineAudioStateCopyWithImpl;
@override @useResult
$Res call({
 double audioStart, double audioEnd
});




}
/// @nodoc
class __$LineAudioStateCopyWithImpl<$Res>
    implements _$LineAudioStateCopyWith<$Res> {
  __$LineAudioStateCopyWithImpl(this._self, this._then);

  final _LineAudioState _self;
  final $Res Function(_LineAudioState) _then;

/// Create a copy of LineAudioState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? audioStart = null,Object? audioEnd = null,}) {
  return _then(_LineAudioState(
audioStart: null == audioStart ? _self.audioStart : audioStart // ignore: cast_nullable_to_non_nullable
as double,audioEnd: null == audioEnd ? _self.audioEnd : audioEnd // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
