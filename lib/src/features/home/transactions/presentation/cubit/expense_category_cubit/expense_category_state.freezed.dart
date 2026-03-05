// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_category_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpenseCategoryState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpenseCategoryState()';
}


}

/// @nodoc
class $ExpenseCategoryStateCopyWith<$Res>  {
$ExpenseCategoryStateCopyWith(ExpenseCategoryState _, $Res Function(ExpenseCategoryState) __);
}


/// Adds pattern-matching-related methods to [ExpenseCategoryState].
extension ExpenseCategoryStatePatterns on ExpenseCategoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExpenseCategoryStateInitial value)?  initial,TResult Function( ExpenseCategoryStateLoading value)?  loading,TResult Function( ExpenseCategoryStateSuccess value)?  success,TResult Function( ExpenseCategoryStateFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExpenseCategoryStateInitial() when initial != null:
return initial(_that);case ExpenseCategoryStateLoading() when loading != null:
return loading(_that);case ExpenseCategoryStateSuccess() when success != null:
return success(_that);case ExpenseCategoryStateFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExpenseCategoryStateInitial value)  initial,required TResult Function( ExpenseCategoryStateLoading value)  loading,required TResult Function( ExpenseCategoryStateSuccess value)  success,required TResult Function( ExpenseCategoryStateFailure value)  failure,}){
final _that = this;
switch (_that) {
case ExpenseCategoryStateInitial():
return initial(_that);case ExpenseCategoryStateLoading():
return loading(_that);case ExpenseCategoryStateSuccess():
return success(_that);case ExpenseCategoryStateFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExpenseCategoryStateInitial value)?  initial,TResult? Function( ExpenseCategoryStateLoading value)?  loading,TResult? Function( ExpenseCategoryStateSuccess value)?  success,TResult? Function( ExpenseCategoryStateFailure value)?  failure,}){
final _that = this;
switch (_that) {
case ExpenseCategoryStateInitial() when initial != null:
return initial(_that);case ExpenseCategoryStateLoading() when loading != null:
return loading(_that);case ExpenseCategoryStateSuccess() when success != null:
return success(_that);case ExpenseCategoryStateFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ExpenseCategoryEntity> categories)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExpenseCategoryStateInitial() when initial != null:
return initial();case ExpenseCategoryStateLoading() when loading != null:
return loading();case ExpenseCategoryStateSuccess() when success != null:
return success(_that.categories);case ExpenseCategoryStateFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ExpenseCategoryEntity> categories)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case ExpenseCategoryStateInitial():
return initial();case ExpenseCategoryStateLoading():
return loading();case ExpenseCategoryStateSuccess():
return success(_that.categories);case ExpenseCategoryStateFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ExpenseCategoryEntity> categories)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case ExpenseCategoryStateInitial() when initial != null:
return initial();case ExpenseCategoryStateLoading() when loading != null:
return loading();case ExpenseCategoryStateSuccess() when success != null:
return success(_that.categories);case ExpenseCategoryStateFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ExpenseCategoryStateInitial implements ExpenseCategoryState {
  const ExpenseCategoryStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpenseCategoryState.initial()';
}


}




/// @nodoc


class ExpenseCategoryStateLoading implements ExpenseCategoryState {
  const ExpenseCategoryStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpenseCategoryState.loading()';
}


}




/// @nodoc


class ExpenseCategoryStateSuccess implements ExpenseCategoryState {
  const ExpenseCategoryStateSuccess({required final  List<ExpenseCategoryEntity> categories}): _categories = categories;
  

 final  List<ExpenseCategoryEntity> _categories;
 List<ExpenseCategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of ExpenseCategoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoryStateSuccessCopyWith<ExpenseCategoryStateSuccess> get copyWith => _$ExpenseCategoryStateSuccessCopyWithImpl<ExpenseCategoryStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryStateSuccess&&const DeepCollectionEquality().equals(other._categories, _categories));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'ExpenseCategoryState.success(categories: $categories)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoryStateSuccessCopyWith<$Res> implements $ExpenseCategoryStateCopyWith<$Res> {
  factory $ExpenseCategoryStateSuccessCopyWith(ExpenseCategoryStateSuccess value, $Res Function(ExpenseCategoryStateSuccess) _then) = _$ExpenseCategoryStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<ExpenseCategoryEntity> categories
});




}
/// @nodoc
class _$ExpenseCategoryStateSuccessCopyWithImpl<$Res>
    implements $ExpenseCategoryStateSuccessCopyWith<$Res> {
  _$ExpenseCategoryStateSuccessCopyWithImpl(this._self, this._then);

  final ExpenseCategoryStateSuccess _self;
  final $Res Function(ExpenseCategoryStateSuccess) _then;

/// Create a copy of ExpenseCategoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categories = null,}) {
  return _then(ExpenseCategoryStateSuccess(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategoryEntity>,
  ));
}


}

/// @nodoc


class ExpenseCategoryStateFailure implements ExpenseCategoryState {
  const ExpenseCategoryStateFailure({required this.message});
  

 final  String message;

/// Create a copy of ExpenseCategoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoryStateFailureCopyWith<ExpenseCategoryStateFailure> get copyWith => _$ExpenseCategoryStateFailureCopyWithImpl<ExpenseCategoryStateFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryStateFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ExpenseCategoryState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoryStateFailureCopyWith<$Res> implements $ExpenseCategoryStateCopyWith<$Res> {
  factory $ExpenseCategoryStateFailureCopyWith(ExpenseCategoryStateFailure value, $Res Function(ExpenseCategoryStateFailure) _then) = _$ExpenseCategoryStateFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ExpenseCategoryStateFailureCopyWithImpl<$Res>
    implements $ExpenseCategoryStateFailureCopyWith<$Res> {
  _$ExpenseCategoryStateFailureCopyWithImpl(this._self, this._then);

  final ExpenseCategoryStateFailure _self;
  final $Res Function(ExpenseCategoryStateFailure) _then;

/// Create a copy of ExpenseCategoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ExpenseCategoryStateFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
