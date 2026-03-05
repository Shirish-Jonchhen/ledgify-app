// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recent_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecentTransaction {

 String get type; String get title; double get amount; double get totalAmount; double get serviceCharge; bool get isCredit; DateTime? get occurredAt;
/// Create a copy of RecentTransaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentTransactionCopyWith<RecentTransaction> get copyWith => _$RecentTransactionCopyWithImpl<RecentTransaction>(this as RecentTransaction, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentTransaction&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.serviceCharge, serviceCharge) || other.serviceCharge == serviceCharge)&&(identical(other.isCredit, isCredit) || other.isCredit == isCredit)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}


@override
int get hashCode => Object.hash(runtimeType,type,title,amount,totalAmount,serviceCharge,isCredit,occurredAt);

@override
String toString() {
  return 'RecentTransaction(type: $type, title: $title, amount: $amount, totalAmount: $totalAmount, serviceCharge: $serviceCharge, isCredit: $isCredit, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class $RecentTransactionCopyWith<$Res>  {
  factory $RecentTransactionCopyWith(RecentTransaction value, $Res Function(RecentTransaction) _then) = _$RecentTransactionCopyWithImpl;
@useResult
$Res call({
 String type, String title, double amount, double totalAmount, double serviceCharge, bool isCredit, DateTime? occurredAt
});




}
/// @nodoc
class _$RecentTransactionCopyWithImpl<$Res>
    implements $RecentTransactionCopyWith<$Res> {
  _$RecentTransactionCopyWithImpl(this._self, this._then);

  final RecentTransaction _self;
  final $Res Function(RecentTransaction) _then;

/// Create a copy of RecentTransaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? title = null,Object? amount = null,Object? totalAmount = null,Object? serviceCharge = null,Object? isCredit = null,Object? occurredAt = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,serviceCharge: null == serviceCharge ? _self.serviceCharge : serviceCharge // ignore: cast_nullable_to_non_nullable
as double,isCredit: null == isCredit ? _self.isCredit : isCredit // ignore: cast_nullable_to_non_nullable
as bool,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecentTransaction].
extension RecentTransactionPatterns on RecentTransaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( RecentTransactionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecentTransactionModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( RecentTransactionModel value)  $default,){
final _that = this;
switch (_that) {
case RecentTransactionModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( RecentTransactionModel value)?  $default,){
final _that = this;
switch (_that) {
case RecentTransactionModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String title,  double amount,  double totalAmount,  double serviceCharge,  bool isCredit,  DateTime? occurredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecentTransactionModel() when $default != null:
return $default(_that.type,_that.title,_that.amount,_that.totalAmount,_that.serviceCharge,_that.isCredit,_that.occurredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String title,  double amount,  double totalAmount,  double serviceCharge,  bool isCredit,  DateTime? occurredAt)  $default,) {final _that = this;
switch (_that) {
case RecentTransactionModel():
return $default(_that.type,_that.title,_that.amount,_that.totalAmount,_that.serviceCharge,_that.isCredit,_that.occurredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String title,  double amount,  double totalAmount,  double serviceCharge,  bool isCredit,  DateTime? occurredAt)?  $default,) {final _that = this;
switch (_that) {
case RecentTransactionModel() when $default != null:
return $default(_that.type,_that.title,_that.amount,_that.totalAmount,_that.serviceCharge,_that.isCredit,_that.occurredAt);case _:
  return null;

}
}

}

/// @nodoc


class RecentTransactionModel extends RecentTransaction {
  const RecentTransactionModel({required this.type, required this.title, required this.amount, required this.totalAmount, required this.serviceCharge, required this.isCredit, required this.occurredAt}): super._();
  

@override final  String type;
@override final  String title;
@override final  double amount;
@override final  double totalAmount;
@override final  double serviceCharge;
@override final  bool isCredit;
@override final  DateTime? occurredAt;

/// Create a copy of RecentTransaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentTransactionModelCopyWith<RecentTransactionModel> get copyWith => _$RecentTransactionModelCopyWithImpl<RecentTransactionModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentTransactionModel&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.serviceCharge, serviceCharge) || other.serviceCharge == serviceCharge)&&(identical(other.isCredit, isCredit) || other.isCredit == isCredit)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}


@override
int get hashCode => Object.hash(runtimeType,type,title,amount,totalAmount,serviceCharge,isCredit,occurredAt);

@override
String toString() {
  return 'RecentTransaction(type: $type, title: $title, amount: $amount, totalAmount: $totalAmount, serviceCharge: $serviceCharge, isCredit: $isCredit, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class $RecentTransactionModelCopyWith<$Res> implements $RecentTransactionCopyWith<$Res> {
  factory $RecentTransactionModelCopyWith(RecentTransactionModel value, $Res Function(RecentTransactionModel) _then) = _$RecentTransactionModelCopyWithImpl;
@override @useResult
$Res call({
 String type, String title, double amount, double totalAmount, double serviceCharge, bool isCredit, DateTime? occurredAt
});




}
/// @nodoc
class _$RecentTransactionModelCopyWithImpl<$Res>
    implements $RecentTransactionModelCopyWith<$Res> {
  _$RecentTransactionModelCopyWithImpl(this._self, this._then);

  final RecentTransactionModel _self;
  final $Res Function(RecentTransactionModel) _then;

/// Create a copy of RecentTransaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? title = null,Object? amount = null,Object? totalAmount = null,Object? serviceCharge = null,Object? isCredit = null,Object? occurredAt = freezed,}) {
  return _then(RecentTransactionModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,serviceCharge: null == serviceCharge ? _self.serviceCharge : serviceCharge // ignore: cast_nullable_to_non_nullable
as double,isCredit: null == isCredit ? _self.isCredit : isCredit // ignore: cast_nullable_to_non_nullable
as bool,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
