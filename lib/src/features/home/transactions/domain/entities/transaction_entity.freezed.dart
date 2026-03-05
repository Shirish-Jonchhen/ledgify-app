// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionEntity {

 String get id; String get type; double get amount; double get totalAmount; String? get paymentMode; String? get paymentMethodLabel; String? get notes; String? get partyName; DateTime? get transactionDate; DateTime? get createdAt; double? get additionalCharge; double? get serviceCharge; double? get discount; double? get vat; double? get paidAmount; bool get isCredit; Uint8List? get photo; String? get categoryName;
/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<TransactionEntity> get copyWith => _$TransactionEntityCopyWithImpl<TransactionEntity>(this as TransactionEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.paymentMode, paymentMode) || other.paymentMode == paymentMode)&&(identical(other.paymentMethodLabel, paymentMethodLabel) || other.paymentMethodLabel == paymentMethodLabel)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.additionalCharge, additionalCharge) || other.additionalCharge == additionalCharge)&&(identical(other.serviceCharge, serviceCharge) || other.serviceCharge == serviceCharge)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.vat, vat) || other.vat == vat)&&(identical(other.paidAmount, paidAmount) || other.paidAmount == paidAmount)&&(identical(other.isCredit, isCredit) || other.isCredit == isCredit)&&const DeepCollectionEquality().equals(other.photo, photo)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,amount,totalAmount,paymentMode,paymentMethodLabel,notes,partyName,transactionDate,createdAt,additionalCharge,serviceCharge,discount,vat,paidAmount,isCredit,const DeepCollectionEquality().hash(photo),categoryName);

@override
String toString() {
  return 'TransactionEntity(id: $id, type: $type, amount: $amount, totalAmount: $totalAmount, paymentMode: $paymentMode, paymentMethodLabel: $paymentMethodLabel, notes: $notes, partyName: $partyName, transactionDate: $transactionDate, createdAt: $createdAt, additionalCharge: $additionalCharge, serviceCharge: $serviceCharge, discount: $discount, vat: $vat, paidAmount: $paidAmount, isCredit: $isCredit, photo: $photo, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class $TransactionEntityCopyWith<$Res>  {
  factory $TransactionEntityCopyWith(TransactionEntity value, $Res Function(TransactionEntity) _then) = _$TransactionEntityCopyWithImpl;
@useResult
$Res call({
 String id, String type, double amount, double totalAmount, String? paymentMode, String? paymentMethodLabel, String? notes, String? partyName, DateTime? transactionDate, DateTime? createdAt, double? additionalCharge, double? serviceCharge, double? discount, double? vat, double? paidAmount, bool isCredit, Uint8List? photo, String? categoryName
});




}
/// @nodoc
class _$TransactionEntityCopyWithImpl<$Res>
    implements $TransactionEntityCopyWith<$Res> {
  _$TransactionEntityCopyWithImpl(this._self, this._then);

  final TransactionEntity _self;
  final $Res Function(TransactionEntity) _then;

/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? totalAmount = null,Object? paymentMode = freezed,Object? paymentMethodLabel = freezed,Object? notes = freezed,Object? partyName = freezed,Object? transactionDate = freezed,Object? createdAt = freezed,Object? additionalCharge = freezed,Object? serviceCharge = freezed,Object? discount = freezed,Object? vat = freezed,Object? paidAmount = freezed,Object? isCredit = null,Object? photo = freezed,Object? categoryName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,paymentMode: freezed == paymentMode ? _self.paymentMode : paymentMode // ignore: cast_nullable_to_non_nullable
as String?,paymentMethodLabel: freezed == paymentMethodLabel ? _self.paymentMethodLabel : paymentMethodLabel // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,partyName: freezed == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String?,transactionDate: freezed == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,additionalCharge: freezed == additionalCharge ? _self.additionalCharge : additionalCharge // ignore: cast_nullable_to_non_nullable
as double?,serviceCharge: freezed == serviceCharge ? _self.serviceCharge : serviceCharge // ignore: cast_nullable_to_non_nullable
as double?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double?,vat: freezed == vat ? _self.vat : vat // ignore: cast_nullable_to_non_nullable
as double?,paidAmount: freezed == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as double?,isCredit: null == isCredit ? _self.isCredit : isCredit // ignore: cast_nullable_to_non_nullable
as bool,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Uint8List?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionEntity].
extension TransactionEntityPatterns on TransactionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( TransactionEntityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionEntityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( TransactionEntityModel value)  $default,){
final _that = this;
switch (_that) {
case TransactionEntityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( TransactionEntityModel value)?  $default,){
final _that = this;
switch (_that) {
case TransactionEntityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  double amount,  double totalAmount,  String? paymentMode,  String? paymentMethodLabel,  String? notes,  String? partyName,  DateTime? transactionDate,  DateTime? createdAt,  double? additionalCharge,  double? serviceCharge,  double? discount,  double? vat,  double? paidAmount,  bool isCredit,  Uint8List? photo,  String? categoryName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionEntityModel() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.totalAmount,_that.paymentMode,_that.paymentMethodLabel,_that.notes,_that.partyName,_that.transactionDate,_that.createdAt,_that.additionalCharge,_that.serviceCharge,_that.discount,_that.vat,_that.paidAmount,_that.isCredit,_that.photo,_that.categoryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  double amount,  double totalAmount,  String? paymentMode,  String? paymentMethodLabel,  String? notes,  String? partyName,  DateTime? transactionDate,  DateTime? createdAt,  double? additionalCharge,  double? serviceCharge,  double? discount,  double? vat,  double? paidAmount,  bool isCredit,  Uint8List? photo,  String? categoryName)  $default,) {final _that = this;
switch (_that) {
case TransactionEntityModel():
return $default(_that.id,_that.type,_that.amount,_that.totalAmount,_that.paymentMode,_that.paymentMethodLabel,_that.notes,_that.partyName,_that.transactionDate,_that.createdAt,_that.additionalCharge,_that.serviceCharge,_that.discount,_that.vat,_that.paidAmount,_that.isCredit,_that.photo,_that.categoryName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  double amount,  double totalAmount,  String? paymentMode,  String? paymentMethodLabel,  String? notes,  String? partyName,  DateTime? transactionDate,  DateTime? createdAt,  double? additionalCharge,  double? serviceCharge,  double? discount,  double? vat,  double? paidAmount,  bool isCredit,  Uint8List? photo,  String? categoryName)?  $default,) {final _that = this;
switch (_that) {
case TransactionEntityModel() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.totalAmount,_that.paymentMode,_that.paymentMethodLabel,_that.notes,_that.partyName,_that.transactionDate,_that.createdAt,_that.additionalCharge,_that.serviceCharge,_that.discount,_that.vat,_that.paidAmount,_that.isCredit,_that.photo,_that.categoryName);case _:
  return null;

}
}

}

/// @nodoc


class TransactionEntityModel extends TransactionEntity {
  const TransactionEntityModel({required this.id, required this.type, required this.amount, required this.totalAmount, this.paymentMode, this.paymentMethodLabel, this.notes, this.partyName, this.transactionDate, this.createdAt, this.additionalCharge, this.serviceCharge, this.discount, this.vat, this.paidAmount, required this.isCredit, this.photo, this.categoryName}): super._();
  

@override final  String id;
@override final  String type;
@override final  double amount;
@override final  double totalAmount;
@override final  String? paymentMode;
@override final  String? paymentMethodLabel;
@override final  String? notes;
@override final  String? partyName;
@override final  DateTime? transactionDate;
@override final  DateTime? createdAt;
@override final  double? additionalCharge;
@override final  double? serviceCharge;
@override final  double? discount;
@override final  double? vat;
@override final  double? paidAmount;
@override final  bool isCredit;
@override final  Uint8List? photo;
@override final  String? categoryName;

/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionEntityModelCopyWith<TransactionEntityModel> get copyWith => _$TransactionEntityModelCopyWithImpl<TransactionEntityModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionEntityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.paymentMode, paymentMode) || other.paymentMode == paymentMode)&&(identical(other.paymentMethodLabel, paymentMethodLabel) || other.paymentMethodLabel == paymentMethodLabel)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.additionalCharge, additionalCharge) || other.additionalCharge == additionalCharge)&&(identical(other.serviceCharge, serviceCharge) || other.serviceCharge == serviceCharge)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.vat, vat) || other.vat == vat)&&(identical(other.paidAmount, paidAmount) || other.paidAmount == paidAmount)&&(identical(other.isCredit, isCredit) || other.isCredit == isCredit)&&const DeepCollectionEquality().equals(other.photo, photo)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,amount,totalAmount,paymentMode,paymentMethodLabel,notes,partyName,transactionDate,createdAt,additionalCharge,serviceCharge,discount,vat,paidAmount,isCredit,const DeepCollectionEquality().hash(photo),categoryName);

@override
String toString() {
  return 'TransactionEntity(id: $id, type: $type, amount: $amount, totalAmount: $totalAmount, paymentMode: $paymentMode, paymentMethodLabel: $paymentMethodLabel, notes: $notes, partyName: $partyName, transactionDate: $transactionDate, createdAt: $createdAt, additionalCharge: $additionalCharge, serviceCharge: $serviceCharge, discount: $discount, vat: $vat, paidAmount: $paidAmount, isCredit: $isCredit, photo: $photo, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class $TransactionEntityModelCopyWith<$Res> implements $TransactionEntityCopyWith<$Res> {
  factory $TransactionEntityModelCopyWith(TransactionEntityModel value, $Res Function(TransactionEntityModel) _then) = _$TransactionEntityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, double amount, double totalAmount, String? paymentMode, String? paymentMethodLabel, String? notes, String? partyName, DateTime? transactionDate, DateTime? createdAt, double? additionalCharge, double? serviceCharge, double? discount, double? vat, double? paidAmount, bool isCredit, Uint8List? photo, String? categoryName
});




}
/// @nodoc
class _$TransactionEntityModelCopyWithImpl<$Res>
    implements $TransactionEntityModelCopyWith<$Res> {
  _$TransactionEntityModelCopyWithImpl(this._self, this._then);

  final TransactionEntityModel _self;
  final $Res Function(TransactionEntityModel) _then;

/// Create a copy of TransactionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? totalAmount = null,Object? paymentMode = freezed,Object? paymentMethodLabel = freezed,Object? notes = freezed,Object? partyName = freezed,Object? transactionDate = freezed,Object? createdAt = freezed,Object? additionalCharge = freezed,Object? serviceCharge = freezed,Object? discount = freezed,Object? vat = freezed,Object? paidAmount = freezed,Object? isCredit = null,Object? photo = freezed,Object? categoryName = freezed,}) {
  return _then(TransactionEntityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,paymentMode: freezed == paymentMode ? _self.paymentMode : paymentMode // ignore: cast_nullable_to_non_nullable
as String?,paymentMethodLabel: freezed == paymentMethodLabel ? _self.paymentMethodLabel : paymentMethodLabel // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,partyName: freezed == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String?,transactionDate: freezed == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,additionalCharge: freezed == additionalCharge ? _self.additionalCharge : additionalCharge // ignore: cast_nullable_to_non_nullable
as double?,serviceCharge: freezed == serviceCharge ? _self.serviceCharge : serviceCharge // ignore: cast_nullable_to_non_nullable
as double?,discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double?,vat: freezed == vat ? _self.vat : vat // ignore: cast_nullable_to_non_nullable
as double?,paidAmount: freezed == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as double?,isCredit: null == isCredit ? _self.isCredit : isCredit // ignore: cast_nullable_to_non_nullable
as bool,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Uint8List?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
