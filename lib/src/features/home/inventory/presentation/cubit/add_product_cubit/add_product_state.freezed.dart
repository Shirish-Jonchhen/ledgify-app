// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_product_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddProductState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddProductState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddProductState()';
}


}

/// @nodoc
class $AddProductStateCopyWith<$Res>  {
$AddProductStateCopyWith(AddProductState _, $Res Function(AddProductState) __);
}


/// Adds pattern-matching-related methods to [AddProductState].
extension AddProductStatePatterns on AddProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddProductStateInitial value)?  initial,TResult Function( AddProductStateLoading value)?  loading,TResult Function( AddProductStateSuccess value)?  success,TResult Function( AddProductStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddProductStateInitial() when initial != null:
return initial(_that);case AddProductStateLoading() when loading != null:
return loading(_that);case AddProductStateSuccess() when success != null:
return success(_that);case AddProductStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddProductStateInitial value)  initial,required TResult Function( AddProductStateLoading value)  loading,required TResult Function( AddProductStateSuccess value)  success,required TResult Function( AddProductStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case AddProductStateInitial():
return initial(_that);case AddProductStateLoading():
return loading(_that);case AddProductStateSuccess():
return success(_that);case AddProductStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddProductStateInitial value)?  initial,TResult? Function( AddProductStateLoading value)?  loading,TResult? Function( AddProductStateSuccess value)?  success,TResult? Function( AddProductStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case AddProductStateInitial() when initial != null:
return initial(_that);case AddProductStateLoading() when loading != null:
return loading(_that);case AddProductStateSuccess() when success != null:
return success(_that);case AddProductStateFailure() when failure != null:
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
case AddProductStateInitial() when initial != null:
return initial();case AddProductStateLoading() when loading != null:
return loading();case AddProductStateSuccess() when success != null:
return success();case AddProductStateFailure() when failure != null:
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
case AddProductStateInitial():
return initial();case AddProductStateLoading():
return loading();case AddProductStateSuccess():
return success();case AddProductStateFailure():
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
case AddProductStateInitial() when initial != null:
return initial();case AddProductStateLoading() when loading != null:
return loading();case AddProductStateSuccess() when success != null:
return success();case AddProductStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class AddProductStateInitial extends AddProductState {
  const AddProductStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddProductStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddProductState.initial()';
}


}




/// @nodoc


class AddProductStateLoading extends AddProductState {
  const AddProductStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddProductStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddProductState.loading()';
}


}




/// @nodoc


class AddProductStateSuccess extends AddProductState {
  const AddProductStateSuccess(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddProductStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddProductState.success()';
}


}




/// @nodoc


class AddProductStateFailure extends AddProductState {
  const AddProductStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of AddProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddProductStateFailureCopyWith<AddProductStateFailure> get copyWith => _$AddProductStateFailureCopyWithImpl<AddProductStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddProductStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddProductState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddProductStateFailureCopyWith<$Res> implements $AddProductStateCopyWith<$Res> {
  factory $AddProductStateFailureCopyWith(AddProductStateFailure value, $Res Function(AddProductStateFailure) _then) = _$AddProductStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddProductStateFailureCopyWithImpl<$Res>
    implements $AddProductStateFailureCopyWith<$Res> {
  _$AddProductStateFailureCopyWithImpl(this._self, this._then);

  final AddProductStateFailure _self;
  final $Res Function(AddProductStateFailure) _then;

/// Create a copy of AddProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddProductStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
