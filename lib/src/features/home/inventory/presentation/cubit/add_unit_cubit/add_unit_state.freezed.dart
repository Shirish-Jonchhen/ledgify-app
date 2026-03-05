// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_unit_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddUnitState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUnitState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddUnitState()';
}


}

/// @nodoc
class $AddUnitStateCopyWith<$Res>  {
$AddUnitStateCopyWith(AddUnitState _, $Res Function(AddUnitState) __);
}


/// Adds pattern-matching-related methods to [AddUnitState].
extension AddUnitStatePatterns on AddUnitState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddUnitStateInitial value)?  initial,TResult Function( AddUnitStateLoading value)?  loading,TResult Function( AddUnitStateSuccess value)?  success,TResult Function( AddUnitStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddUnitStateInitial() when initial != null:
return initial(_that);case AddUnitStateLoading() when loading != null:
return loading(_that);case AddUnitStateSuccess() when success != null:
return success(_that);case AddUnitStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddUnitStateInitial value)  initial,required TResult Function( AddUnitStateLoading value)  loading,required TResult Function( AddUnitStateSuccess value)  success,required TResult Function( AddUnitStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case AddUnitStateInitial():
return initial(_that);case AddUnitStateLoading():
return loading(_that);case AddUnitStateSuccess():
return success(_that);case AddUnitStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddUnitStateInitial value)?  initial,TResult? Function( AddUnitStateLoading value)?  loading,TResult? Function( AddUnitStateSuccess value)?  success,TResult? Function( AddUnitStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case AddUnitStateInitial() when initial != null:
return initial(_that);case AddUnitStateLoading() when loading != null:
return loading(_that);case AddUnitStateSuccess() when success != null:
return success(_that);case AddUnitStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddUnitStateInitial() when initial != null:
return initial();case AddUnitStateLoading() when loading != null:
return loading();case AddUnitStateSuccess() when success != null:
return success();case AddUnitStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case AddUnitStateInitial():
return initial();case AddUnitStateLoading():
return loading();case AddUnitStateSuccess():
return success();case AddUnitStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case AddUnitStateInitial() when initial != null:
return initial();case AddUnitStateLoading() when loading != null:
return loading();case AddUnitStateSuccess() when success != null:
return success();case AddUnitStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class AddUnitStateInitial extends AddUnitState {
  const AddUnitStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUnitStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddUnitState.initial()';
}


}




/// @nodoc


class AddUnitStateLoading extends AddUnitState {
  const AddUnitStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUnitStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddUnitState.loading()';
}


}




/// @nodoc


class AddUnitStateSuccess extends AddUnitState {
  const AddUnitStateSuccess(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUnitStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddUnitState.success()';
}


}




/// @nodoc


class AddUnitStateFailure extends AddUnitState {
  const AddUnitStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of AddUnitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddUnitStateFailureCopyWith<AddUnitStateFailure> get copyWith => _$AddUnitStateFailureCopyWithImpl<AddUnitStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUnitStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddUnitState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddUnitStateFailureCopyWith<$Res> implements $AddUnitStateCopyWith<$Res> {
  factory $AddUnitStateFailureCopyWith(AddUnitStateFailure value, $Res Function(AddUnitStateFailure) _then) = _$AddUnitStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddUnitStateFailureCopyWithImpl<$Res>
    implements $AddUnitStateFailureCopyWith<$Res> {
  _$AddUnitStateFailureCopyWithImpl(this._self, this._then);

  final AddUnitStateFailure _self;
  final $Res Function(AddUnitStateFailure) _then;

/// Create a copy of AddUnitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddUnitStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
