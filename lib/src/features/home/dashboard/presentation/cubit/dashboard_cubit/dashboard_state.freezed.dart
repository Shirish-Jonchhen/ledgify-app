// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DashboardState()';
}


}

/// @nodoc
class $DashboardStateCopyWith<$Res>  {
$DashboardStateCopyWith(DashboardState _, $Res Function(DashboardState) __);
}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DashboardStateInitial value)?  initial,TResult Function( DashboardStateLoading value)?  loading,TResult Function( DashboardStateSuccess value)?  success,TResult Function( DashboardStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DashboardStateInitial() when initial != null:
return initial(_that);case DashboardStateLoading() when loading != null:
return loading(_that);case DashboardStateSuccess() when success != null:
return success(_that);case DashboardStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DashboardStateInitial value)  initial,required TResult Function( DashboardStateLoading value)  loading,required TResult Function( DashboardStateSuccess value)  success,required TResult Function( DashboardStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case DashboardStateInitial():
return initial(_that);case DashboardStateLoading():
return loading(_that);case DashboardStateSuccess():
return success(_that);case DashboardStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DashboardStateInitial value)?  initial,TResult? Function( DashboardStateLoading value)?  loading,TResult? Function( DashboardStateSuccess value)?  success,TResult? Function( DashboardStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case DashboardStateInitial() when initial != null:
return initial(_that);case DashboardStateLoading() when loading != null:
return loading(_that);case DashboardStateSuccess() when success != null:
return success(_that);case DashboardStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( DashboardData data)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DashboardStateInitial() when initial != null:
return initial();case DashboardStateLoading() when loading != null:
return loading();case DashboardStateSuccess() when success != null:
return success(_that.data);case DashboardStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( DashboardData data)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case DashboardStateInitial():
return initial();case DashboardStateLoading():
return loading();case DashboardStateSuccess():
return success(_that.data);case DashboardStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( DashboardData data)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case DashboardStateInitial() when initial != null:
return initial();case DashboardStateLoading() when loading != null:
return loading();case DashboardStateSuccess() when success != null:
return success(_that.data);case DashboardStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class DashboardStateInitial extends DashboardState {
  const DashboardStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DashboardState.initial()';
}


}




/// @nodoc


class DashboardStateLoading extends DashboardState {
  const DashboardStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DashboardState.loading()';
}


}




/// @nodoc


class DashboardStateSuccess extends DashboardState {
  const DashboardStateSuccess({required this.data}): super._();
  

 final  DashboardData data;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateSuccessCopyWith<DashboardStateSuccess> get copyWith => _$DashboardStateSuccessCopyWithImpl<DashboardStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStateSuccess&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'DashboardState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $DashboardStateSuccessCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $DashboardStateSuccessCopyWith(DashboardStateSuccess value, $Res Function(DashboardStateSuccess) _then) = _$DashboardStateSuccessCopyWithImpl;
@useResult
$Res call({
 DashboardData data
});


$DashboardDataCopyWith<$Res> get data;

}
/// @nodoc
class _$DashboardStateSuccessCopyWithImpl<$Res>
    implements $DashboardStateSuccessCopyWith<$Res> {
  _$DashboardStateSuccessCopyWithImpl(this._self, this._then);

  final DashboardStateSuccess _self;
  final $Res Function(DashboardStateSuccess) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(DashboardStateSuccess(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as DashboardData,
  ));
}

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardDataCopyWith<$Res> get data {
  
  return $DashboardDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class DashboardStateFailure extends DashboardState {
  const DashboardStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateFailureCopyWith<DashboardStateFailure> get copyWith => _$DashboardStateFailureCopyWithImpl<DashboardStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'DashboardState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $DashboardStateFailureCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $DashboardStateFailureCopyWith(DashboardStateFailure value, $Res Function(DashboardStateFailure) _then) = _$DashboardStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DashboardStateFailureCopyWithImpl<$Res>
    implements $DashboardStateFailureCopyWith<$Res> {
  _$DashboardStateFailureCopyWithImpl(this._self, this._then);

  final DashboardStateFailure _self;
  final $Res Function(DashboardStateFailure) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(DashboardStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
