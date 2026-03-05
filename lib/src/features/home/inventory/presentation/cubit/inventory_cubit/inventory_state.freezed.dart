// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InventoryState()';
}


}

/// @nodoc
class $InventoryStateCopyWith<$Res>  {
$InventoryStateCopyWith(InventoryState _, $Res Function(InventoryState) __);
}


/// Adds pattern-matching-related methods to [InventoryState].
extension InventoryStatePatterns on InventoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InventoryStateInitial value)?  initial,TResult Function( InventoryStateLoading value)?  loading,TResult Function( InventoryStateSuccess value)?  success,TResult Function( InventoryStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InventoryStateInitial() when initial != null:
return initial(_that);case InventoryStateLoading() when loading != null:
return loading(_that);case InventoryStateSuccess() when success != null:
return success(_that);case InventoryStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InventoryStateInitial value)  initial,required TResult Function( InventoryStateLoading value)  loading,required TResult Function( InventoryStateSuccess value)  success,required TResult Function( InventoryStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case InventoryStateInitial():
return initial(_that);case InventoryStateLoading():
return loading(_that);case InventoryStateSuccess():
return success(_that);case InventoryStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InventoryStateInitial value)?  initial,TResult? Function( InventoryStateLoading value)?  loading,TResult? Function( InventoryStateSuccess value)?  success,TResult? Function( InventoryStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case InventoryStateInitial() when initial != null:
return initial(_that);case InventoryStateLoading() when loading != null:
return loading(_that);case InventoryStateSuccess() when success != null:
return success(_that);case InventoryStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ProductEntity> products)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InventoryStateInitial() when initial != null:
return initial();case InventoryStateLoading() when loading != null:
return loading();case InventoryStateSuccess() when success != null:
return success(_that.products);case InventoryStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ProductEntity> products)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case InventoryStateInitial():
return initial();case InventoryStateLoading():
return loading();case InventoryStateSuccess():
return success(_that.products);case InventoryStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ProductEntity> products)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case InventoryStateInitial() when initial != null:
return initial();case InventoryStateLoading() when loading != null:
return loading();case InventoryStateSuccess() when success != null:
return success(_that.products);case InventoryStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InventoryStateInitial extends InventoryState {
  const InventoryStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InventoryState.initial()';
}


}




/// @nodoc


class InventoryStateLoading extends InventoryState {
  const InventoryStateLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InventoryState.loading()';
}


}




/// @nodoc


class InventoryStateSuccess extends InventoryState {
  const InventoryStateSuccess({required final  List<ProductEntity> products}): _products = products,super._();
  

 final  List<ProductEntity> _products;
 List<ProductEntity> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of InventoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryStateSuccessCopyWith<InventoryStateSuccess> get copyWith => _$InventoryStateSuccessCopyWithImpl<InventoryStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryStateSuccess&&const DeepCollectionEquality().equals(other._products, _products));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));

@override
String toString() {
  return 'InventoryState.success(products: $products)';
}


}

/// @nodoc
abstract mixin class $InventoryStateSuccessCopyWith<$Res> implements $InventoryStateCopyWith<$Res> {
  factory $InventoryStateSuccessCopyWith(InventoryStateSuccess value, $Res Function(InventoryStateSuccess) _then) = _$InventoryStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<ProductEntity> products
});




}
/// @nodoc
class _$InventoryStateSuccessCopyWithImpl<$Res>
    implements $InventoryStateSuccessCopyWith<$Res> {
  _$InventoryStateSuccessCopyWithImpl(this._self, this._then);

  final InventoryStateSuccess _self;
  final $Res Function(InventoryStateSuccess) _then;

/// Create a copy of InventoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(InventoryStateSuccess(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductEntity>,
  ));
}


}

/// @nodoc


class InventoryStateFailure extends InventoryState {
  const InventoryStateFailure({required this.message}): super._();
  

 final  String message;

/// Create a copy of InventoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryStateFailureCopyWith<InventoryStateFailure> get copyWith => _$InventoryStateFailureCopyWithImpl<InventoryStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'InventoryState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $InventoryStateFailureCopyWith<$Res> implements $InventoryStateCopyWith<$Res> {
  factory $InventoryStateFailureCopyWith(InventoryStateFailure value, $Res Function(InventoryStateFailure) _then) = _$InventoryStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$InventoryStateFailureCopyWithImpl<$Res>
    implements $InventoryStateFailureCopyWith<$Res> {
  _$InventoryStateFailureCopyWithImpl(this._self, this._then);

  final InventoryStateFailure _self;
  final $Res Function(InventoryStateFailure) _then;

/// Create a copy of InventoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(InventoryStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
