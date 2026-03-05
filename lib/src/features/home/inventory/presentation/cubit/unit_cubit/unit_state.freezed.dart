// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unit_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UnitState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UnitState()';
}


}

/// @nodoc
class $UnitStateCopyWith<$Res>  {
$UnitStateCopyWith(UnitState _, $Res Function(UnitState) __);
}


/// Adds pattern-matching-related methods to [UnitState].
extension UnitStatePatterns on UnitState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UnitStateInitial value)?  initial,TResult Function( UnitStateLoading value)?  loading,TResult Function( UnitStateSuccess value)?  success,TResult Function( UnitStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UnitStateInitial() when initial != null:
return initial(_that);case UnitStateLoading() when loading != null:
return loading(_that);case UnitStateSuccess() when success != null:
return success(_that);case UnitStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UnitStateInitial value)  initial,required TResult Function( UnitStateLoading value)  loading,required TResult Function( UnitStateSuccess value)  success,required TResult Function( UnitStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case UnitStateInitial():
return initial(_that);case UnitStateLoading():
return loading(_that);case UnitStateSuccess():
return success(_that);case UnitStateFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UnitStateInitial value)?  initial,TResult? Function( UnitStateLoading value)?  loading,TResult? Function( UnitStateSuccess value)?  success,TResult? Function( UnitStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case UnitStateInitial() when initial != null:
return initial(_that);case UnitStateLoading() when loading != null:
return loading(_that);case UnitStateSuccess() when success != null:
return success(_that);case UnitStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<UnitEntity> units)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UnitStateInitial() when initial != null:
return initial();case UnitStateLoading() when loading != null:
return loading();case UnitStateSuccess() when success != null:
return success(_that.units);case UnitStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<UnitEntity> units)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case UnitStateInitial():
return initial();case UnitStateLoading():
return loading();case UnitStateSuccess():
return success(_that.units);case UnitStateFailure():
return failure(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<UnitEntity> units)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case UnitStateInitial() when initial != null:
return initial();case UnitStateLoading() when loading != null:
return loading();case UnitStateSuccess() when success != null:
return success(_that.units);case UnitStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class UnitStateInitial extends UnitState {
  const UnitStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UnitState.initial()';
}


}




/// @nodoc


class UnitStateLoading extends UnitState {
  const UnitStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UnitState.loading()';
}


}




/// @nodoc


class UnitStateSuccess extends UnitState {
  const UnitStateSuccess({required final  List<UnitEntity> units}): _units = units,super._();
  

 final  List<UnitEntity> _units;
 List<UnitEntity> get units {
  if (_units is EqualUnmodifiableListView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_units);
}


/// Create a copy of UnitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitStateSuccessCopyWith<UnitStateSuccess> get copyWith => _$UnitStateSuccessCopyWithImpl<UnitStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitStateSuccess&&const DeepCollectionEquality().equals(other._units, _units));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_units));

@override
String toString() {
  return 'UnitState.success(units: $units)';
}


}

/// @nodoc
abstract mixin class $UnitStateSuccessCopyWith<$Res> implements $UnitStateCopyWith<$Res> {
  factory $UnitStateSuccessCopyWith(UnitStateSuccess value, $Res Function(UnitStateSuccess) _then) = _$UnitStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<UnitEntity> units
});




}
/// @nodoc
class _$UnitStateSuccessCopyWithImpl<$Res>
    implements $UnitStateSuccessCopyWith<$Res> {
  _$UnitStateSuccessCopyWithImpl(this._self, this._then);

  final UnitStateSuccess _self;
  final $Res Function(UnitStateSuccess) _then;

/// Create a copy of UnitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? units = null,}) {
  return _then(UnitStateSuccess(
units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as List<UnitEntity>,
  ));
}


}

/// @nodoc


class UnitStateFailure extends UnitState {
  const UnitStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of UnitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitStateFailureCopyWith<UnitStateFailure> get copyWith => _$UnitStateFailureCopyWithImpl<UnitStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UnitState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $UnitStateFailureCopyWith<$Res> implements $UnitStateCopyWith<$Res> {
  factory $UnitStateFailureCopyWith(UnitStateFailure value, $Res Function(UnitStateFailure) _then) = _$UnitStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$UnitStateFailureCopyWithImpl<$Res>
    implements $UnitStateFailureCopyWith<$Res> {
  _$UnitStateFailureCopyWithImpl(this._self, this._then);

  final UnitStateFailure _self;
  final $Res Function(UnitStateFailure) _then;

/// Create a copy of UnitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(UnitStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
