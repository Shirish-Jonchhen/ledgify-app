// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'party_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PartyState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PartyState()';
}


}

/// @nodoc
class $PartyStateCopyWith<$Res>  {
$PartyStateCopyWith(PartyState _, $Res Function(PartyState) __);
}


/// Adds pattern-matching-related methods to [PartyState].
extension PartyStatePatterns on PartyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PartyStateInitial value)?  initial,TResult Function( PartyStateLoading value)?  loading,TResult Function( PartyStateSuccess value)?  success,TResult Function( PartyStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PartyStateInitial() when initial != null:
return initial(_that);case PartyStateLoading() when loading != null:
return loading(_that);case PartyStateSuccess() when success != null:
return success(_that);case PartyStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PartyStateInitial value)  initial,required TResult Function( PartyStateLoading value)  loading,required TResult Function( PartyStateSuccess value)  success,required TResult Function( PartyStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case PartyStateInitial():
return initial(_that);case PartyStateLoading():
return loading(_that);case PartyStateSuccess():
return success(_that);case PartyStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PartyStateInitial value)?  initial,TResult? Function( PartyStateLoading value)?  loading,TResult? Function( PartyStateSuccess value)?  success,TResult? Function( PartyStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PartyStateInitial() when initial != null:
return initial(_that);case PartyStateLoading() when loading != null:
return loading(_that);case PartyStateSuccess() when success != null:
return success(_that);case PartyStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<PartyEntity> parties)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PartyStateInitial() when initial != null:
return initial();case PartyStateLoading() when loading != null:
return loading();case PartyStateSuccess() when success != null:
return success(_that.parties);case PartyStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<PartyEntity> parties)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case PartyStateInitial():
return initial();case PartyStateLoading():
return loading();case PartyStateSuccess():
return success(_that.parties);case PartyStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<PartyEntity> parties)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case PartyStateInitial() when initial != null:
return initial();case PartyStateLoading() when loading != null:
return loading();case PartyStateSuccess() when success != null:
return success(_that.parties);case PartyStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class PartyStateInitial extends PartyState {
  const PartyStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PartyState.initial()';
}


}




/// @nodoc


class PartyStateLoading extends PartyState {
  const PartyStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PartyState.loading()';
}


}




/// @nodoc


class PartyStateSuccess extends PartyState {
  const PartyStateSuccess({required final  List<PartyEntity> parties}): _parties = parties,super._();
  

 final  List<PartyEntity> _parties;
 List<PartyEntity> get parties {
  if (_parties is EqualUnmodifiableListView) return _parties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parties);
}


/// Create a copy of PartyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyStateSuccessCopyWith<PartyStateSuccess> get copyWith => _$PartyStateSuccessCopyWithImpl<PartyStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyStateSuccess&&const DeepCollectionEquality().equals(other._parties, _parties));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_parties));

@override
String toString() {
  return 'PartyState.success(parties: $parties)';
}


}

/// @nodoc
abstract mixin class $PartyStateSuccessCopyWith<$Res> implements $PartyStateCopyWith<$Res> {
  factory $PartyStateSuccessCopyWith(PartyStateSuccess value, $Res Function(PartyStateSuccess) _then) = _$PartyStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<PartyEntity> parties
});




}
/// @nodoc
class _$PartyStateSuccessCopyWithImpl<$Res>
    implements $PartyStateSuccessCopyWith<$Res> {
  _$PartyStateSuccessCopyWithImpl(this._self, this._then);

  final PartyStateSuccess _self;
  final $Res Function(PartyStateSuccess) _then;

/// Create a copy of PartyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? parties = null,}) {
  return _then(PartyStateSuccess(
parties: null == parties ? _self._parties : parties // ignore: cast_nullable_to_non_nullable
as List<PartyEntity>,
  ));
}


}

/// @nodoc


class PartyStateFailure extends PartyState {
  const PartyStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of PartyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyStateFailureCopyWith<PartyStateFailure> get copyWith => _$PartyStateFailureCopyWithImpl<PartyStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'PartyState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $PartyStateFailureCopyWith<$Res> implements $PartyStateCopyWith<$Res> {
  factory $PartyStateFailureCopyWith(PartyStateFailure value, $Res Function(PartyStateFailure) _then) = _$PartyStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$PartyStateFailureCopyWithImpl<$Res>
    implements $PartyStateFailureCopyWith<$Res> {
  _$PartyStateFailureCopyWithImpl(this._self, this._then);

  final PartyStateFailure _self;
  final $Res Function(PartyStateFailure) _then;

/// Create a copy of PartyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(PartyStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
