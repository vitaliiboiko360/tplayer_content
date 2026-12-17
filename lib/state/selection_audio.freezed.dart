// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'selection_audio.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SelectionAudioState {

 double get start; double get end;
/// Create a copy of SelectionAudioState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectionAudioStateCopyWith<SelectionAudioState> get copyWith => _$SelectionAudioStateCopyWithImpl<SelectionAudioState>(this as SelectionAudioState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SelectionAudioState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectionAudioState&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end));
}


@override
int get hashCode {
  final _this = this as SelectionAudioState;
  return Object.hash(runtimeType,_this.start,_this.end);
}

@override
String toString() {
  final _this = this as SelectionAudioState;
  return 'SelectionAudioState(start: ${_this.start}, end: ${_this.end})';
}


}

/// @nodoc
abstract mixin class $SelectionAudioStateCopyWith<$Res>  {
  factory $SelectionAudioStateCopyWith(SelectionAudioState value, $Res Function(SelectionAudioState) _then) = _$SelectionAudioStateCopyWithImpl;
@useResult
$Res call({
 double start, double end
});




}
/// @nodoc
class _$SelectionAudioStateCopyWithImpl<$Res>
    implements $SelectionAudioStateCopyWith<$Res> {
  _$SelectionAudioStateCopyWithImpl(this._self, this._then);

  final SelectionAudioState _self;
  final $Res Function(SelectionAudioState) _then;

/// Create a copy of SelectionAudioState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(SelectionAudioState(

  ));
}

}


/// Adds pattern-matching-related methods to [SelectionAudioState].
extension SelectionAudioStatePatterns on SelectionAudioState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SelectionAudioState value)?  withValues,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelectionAudioState() when withValues != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SelectionAudioState value)  withValues,}){
final _that = this;
switch (_that) {
case _SelectionAudioState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SelectionAudioState value)?  withValues,}){
final _that = this;
switch (_that) {
case _SelectionAudioState() when withValues != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double start,  double end)?  withValues,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelectionAudioState() when withValues != null:
return withValues(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double start,  double end)  withValues,}) {final _that = this;
switch (_that) {
case _SelectionAudioState():
return withValues(_that.start,_that.end);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double start,  double end)?  withValues,}) {final _that = this;
switch (_that) {
case _SelectionAudioState() when withValues != null:
return withValues(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class _SelectionAudioState implements SelectionAudioState {
  const _SelectionAudioState({required this.start, required this.end});
  

@override final  double start;
@override final  double end;

/// Create a copy of SelectionAudioState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectionAudioStateCopyWith<_SelectionAudioState> get copyWith => __$SelectionAudioStateCopyWithImpl<_SelectionAudioState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectionAudioState&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,end);
}

@override
String toString() {
    return 'SelectionAudioState.withValues(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$SelectionAudioStateCopyWith<$Res> implements $SelectionAudioStateCopyWith<$Res> {
  factory _$SelectionAudioStateCopyWith(_SelectionAudioState value, $Res Function(_SelectionAudioState) _then) = __$SelectionAudioStateCopyWithImpl;
@override @useResult
$Res call({
 double start, double end
});




}
/// @nodoc
class __$SelectionAudioStateCopyWithImpl<$Res>
    implements _$SelectionAudioStateCopyWith<$Res> {
  __$SelectionAudioStateCopyWithImpl(this._self, this._then);

  final _SelectionAudioState _self;
  final $Res Function(_SelectionAudioState) _then;

/// Create a copy of SelectionAudioState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(_SelectionAudioState(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
