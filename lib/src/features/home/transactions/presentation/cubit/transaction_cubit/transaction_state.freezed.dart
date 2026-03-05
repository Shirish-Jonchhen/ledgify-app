// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionState()';
}


}

/// @nodoc
class $TransactionStateCopyWith<$Res>  {
$TransactionStateCopyWith(TransactionState _, $Res Function(TransactionState) __);
}


/// Adds pattern-matching-related methods to [TransactionState].
extension TransactionStatePatterns on TransactionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionStateInitial value)?  initial,TResult Function( TransactionStateLoading value)?  loading,TResult Function( TransactionStateSuccess value)?  success,TResult Function( TransactionStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionStateInitial() when initial != null:
return initial(_that);case TransactionStateLoading() when loading != null:
return loading(_that);case TransactionStateSuccess() when success != null:
return success(_that);case TransactionStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionStateInitial value)  initial,required TResult Function( TransactionStateLoading value)  loading,required TResult Function( TransactionStateSuccess value)  success,required TResult Function( TransactionStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case TransactionStateInitial():
return initial(_that);case TransactionStateLoading():
return loading(_that);case TransactionStateSuccess():
return success(_that);case TransactionStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionStateInitial value)?  initial,TResult? Function( TransactionStateLoading value)?  loading,TResult? Function( TransactionStateSuccess value)?  success,TResult? Function( TransactionStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case TransactionStateInitial() when initial != null:
return initial(_that);case TransactionStateLoading() when loading != null:
return loading(_that);case TransactionStateSuccess() when success != null:
return success(_that);case TransactionStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<TransactionEntity> transactions)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionStateInitial() when initial != null:
return initial();case TransactionStateLoading() when loading != null:
return loading();case TransactionStateSuccess() when success != null:
return success(_that.transactions);case TransactionStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<TransactionEntity> transactions)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case TransactionStateInitial():
return initial();case TransactionStateLoading():
return loading();case TransactionStateSuccess():
return success(_that.transactions);case TransactionStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<TransactionEntity> transactions)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case TransactionStateInitial() when initial != null:
return initial();case TransactionStateLoading() when loading != null:
return loading();case TransactionStateSuccess() when success != null:
return success(_that.transactions);case TransactionStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TransactionStateInitial extends TransactionState {
  const TransactionStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionState.initial()';
}


}




/// @nodoc


class TransactionStateLoading extends TransactionState {
  const TransactionStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionState.loading()';
}


}




/// @nodoc


class TransactionStateSuccess extends TransactionState {
  const TransactionStateSuccess({required final  List<TransactionEntity> transactions}): _transactions = transactions,super._();
  

 final  List<TransactionEntity> _transactions;
 List<TransactionEntity> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}


/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionStateSuccessCopyWith<TransactionStateSuccess> get copyWith => _$TransactionStateSuccessCopyWithImpl<TransactionStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionStateSuccess&&const DeepCollectionEquality().equals(other._transactions, _transactions));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_transactions));

@override
String toString() {
  return 'TransactionState.success(transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class $TransactionStateSuccessCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory $TransactionStateSuccessCopyWith(TransactionStateSuccess value, $Res Function(TransactionStateSuccess) _then) = _$TransactionStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<TransactionEntity> transactions
});




}
/// @nodoc
class _$TransactionStateSuccessCopyWithImpl<$Res>
    implements $TransactionStateSuccessCopyWith<$Res> {
  _$TransactionStateSuccessCopyWithImpl(this._self, this._then);

  final TransactionStateSuccess _self;
  final $Res Function(TransactionStateSuccess) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactions = null,}) {
  return _then(TransactionStateSuccess(
transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,
  ));
}


}

/// @nodoc


class TransactionStateFailure extends TransactionState {
  const TransactionStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionStateFailureCopyWith<TransactionStateFailure> get copyWith => _$TransactionStateFailureCopyWithImpl<TransactionStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TransactionState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $TransactionStateFailureCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory $TransactionStateFailureCopyWith(TransactionStateFailure value, $Res Function(TransactionStateFailure) _then) = _$TransactionStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TransactionStateFailureCopyWithImpl<$Res>
    implements $TransactionStateFailureCopyWith<$Res> {
  _$TransactionStateFailureCopyWithImpl(this._self, this._then);

  final TransactionStateFailure _self;
  final $Res Function(TransactionStateFailure) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TransactionStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
