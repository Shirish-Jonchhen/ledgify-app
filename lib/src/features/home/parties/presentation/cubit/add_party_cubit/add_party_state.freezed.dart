// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_party_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddPartyState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddPartyState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddPartyState()';
}


}

/// @nodoc
class $AddPartyStateCopyWith<$Res>  {
$AddPartyStateCopyWith(AddPartyState _, $Res Function(AddPartyState) __);
}


/// Adds pattern-matching-related methods to [AddPartyState].
extension AddPartyStatePatterns on AddPartyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddPartyStateInitial value)?  initial,TResult Function( AddPartyStateLoading value)?  loading,TResult Function( AddPartyStateSuccess value)?  success,TResult Function( AddPartyStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddPartyStateInitial() when initial != null:
return initial(_that);case AddPartyStateLoading() when loading != null:
return loading(_that);case AddPartyStateSuccess() when success != null:
return success(_that);case AddPartyStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddPartyStateInitial value)  initial,required TResult Function( AddPartyStateLoading value)  loading,required TResult Function( AddPartyStateSuccess value)  success,required TResult Function( AddPartyStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case AddPartyStateInitial():
return initial(_that);case AddPartyStateLoading():
return loading(_that);case AddPartyStateSuccess():
return success(_that);case AddPartyStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddPartyStateInitial value)?  initial,TResult? Function( AddPartyStateLoading value)?  loading,TResult? Function( AddPartyStateSuccess value)?  success,TResult? Function( AddPartyStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case AddPartyStateInitial() when initial != null:
return initial(_that);case AddPartyStateLoading() when loading != null:
return loading(_that);case AddPartyStateSuccess() when success != null:
return success(_that);case AddPartyStateFailure() when failure != null:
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
case AddPartyStateInitial() when initial != null:
return initial();case AddPartyStateLoading() when loading != null:
return loading();case AddPartyStateSuccess() when success != null:
return success();case AddPartyStateFailure() when failure != null:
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
case AddPartyStateInitial():
return initial();case AddPartyStateLoading():
return loading();case AddPartyStateSuccess():
return success();case AddPartyStateFailure():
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
case AddPartyStateInitial() when initial != null:
return initial();case AddPartyStateLoading() when loading != null:
return loading();case AddPartyStateSuccess() when success != null:
return success();case AddPartyStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class AddPartyStateInitial extends AddPartyState {
  const AddPartyStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddPartyStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddPartyState.initial()';
}


}




/// @nodoc


class AddPartyStateLoading extends AddPartyState {
  const AddPartyStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddPartyStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddPartyState.loading()';
}


}




/// @nodoc


class AddPartyStateSuccess extends AddPartyState {
  const AddPartyStateSuccess(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddPartyStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddPartyState.success()';
}


}




/// @nodoc


class AddPartyStateFailure extends AddPartyState {
  const AddPartyStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of AddPartyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddPartyStateFailureCopyWith<AddPartyStateFailure> get copyWith => _$AddPartyStateFailureCopyWithImpl<AddPartyStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddPartyStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddPartyState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddPartyStateFailureCopyWith<$Res> implements $AddPartyStateCopyWith<$Res> {
  factory $AddPartyStateFailureCopyWith(AddPartyStateFailure value, $Res Function(AddPartyStateFailure) _then) = _$AddPartyStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddPartyStateFailureCopyWithImpl<$Res>
    implements $AddPartyStateFailureCopyWith<$Res> {
  _$AddPartyStateFailureCopyWithImpl(this._self, this._then);

  final AddPartyStateFailure _self;
  final $Res Function(AddPartyStateFailure) _then;

/// Create a copy of AddPartyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddPartyStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
