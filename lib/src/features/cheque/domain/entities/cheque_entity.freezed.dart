// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cheque_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChequeEntity {

 String get id; String get transactionId; String get chequeNumber; String get chequeType;// received or issued
 String? get depositedBankId; String? get issuedBankId; String get issueDate; String? get dueDate; double get amount; String get status; String get transactionType; String? get partyName; String? get bankName; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ChequeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChequeEntityCopyWith<ChequeEntity> get copyWith => _$ChequeEntityCopyWithImpl<ChequeEntity>(this as ChequeEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChequeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.chequeType, chequeType) || other.chequeType == chequeType)&&(identical(other.depositedBankId, depositedBankId) || other.depositedBankId == depositedBankId)&&(identical(other.issuedBankId, issuedBankId) || other.issuedBankId == issuedBankId)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionType, transactionType) || other.transactionType == transactionType)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,transactionId,chequeNumber,chequeType,depositedBankId,issuedBankId,issueDate,dueDate,amount,status,transactionType,partyName,bankName,createdAt,updatedAt);

@override
String toString() {
  return 'ChequeEntity(id: $id, transactionId: $transactionId, chequeNumber: $chequeNumber, chequeType: $chequeType, depositedBankId: $depositedBankId, issuedBankId: $issuedBankId, issueDate: $issueDate, dueDate: $dueDate, amount: $amount, status: $status, transactionType: $transactionType, partyName: $partyName, bankName: $bankName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ChequeEntityCopyWith<$Res>  {
  factory $ChequeEntityCopyWith(ChequeEntity value, $Res Function(ChequeEntity) _then) = _$ChequeEntityCopyWithImpl;
@useResult
$Res call({
 String id, String transactionId, String chequeNumber, String chequeType, String? depositedBankId, String? issuedBankId, String issueDate, String? dueDate, double amount, String status, String transactionType, String? partyName, String? bankName, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ChequeEntityCopyWithImpl<$Res>
    implements $ChequeEntityCopyWith<$Res> {
  _$ChequeEntityCopyWithImpl(this._self, this._then);

  final ChequeEntity _self;
  final $Res Function(ChequeEntity) _then;

/// Create a copy of ChequeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? transactionId = null,Object? chequeNumber = null,Object? chequeType = null,Object? depositedBankId = freezed,Object? issuedBankId = freezed,Object? issueDate = null,Object? dueDate = freezed,Object? amount = null,Object? status = null,Object? transactionType = null,Object? partyName = freezed,Object? bankName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,chequeNumber: null == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String,chequeType: null == chequeType ? _self.chequeType : chequeType // ignore: cast_nullable_to_non_nullable
as String,depositedBankId: freezed == depositedBankId ? _self.depositedBankId : depositedBankId // ignore: cast_nullable_to_non_nullable
as String?,issuedBankId: freezed == issuedBankId ? _self.issuedBankId : issuedBankId // ignore: cast_nullable_to_non_nullable
as String?,issueDate: null == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as String,partyName: freezed == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChequeEntity].
extension ChequeEntityPatterns on ChequeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChequeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChequeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChequeEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChequeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChequeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChequeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String transactionId,  String chequeNumber,  String chequeType,  String? depositedBankId,  String? issuedBankId,  String issueDate,  String? dueDate,  double amount,  String status,  String transactionType,  String? partyName,  String? bankName,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChequeEntity() when $default != null:
return $default(_that.id,_that.transactionId,_that.chequeNumber,_that.chequeType,_that.depositedBankId,_that.issuedBankId,_that.issueDate,_that.dueDate,_that.amount,_that.status,_that.transactionType,_that.partyName,_that.bankName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String transactionId,  String chequeNumber,  String chequeType,  String? depositedBankId,  String? issuedBankId,  String issueDate,  String? dueDate,  double amount,  String status,  String transactionType,  String? partyName,  String? bankName,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ChequeEntity():
return $default(_that.id,_that.transactionId,_that.chequeNumber,_that.chequeType,_that.depositedBankId,_that.issuedBankId,_that.issueDate,_that.dueDate,_that.amount,_that.status,_that.transactionType,_that.partyName,_that.bankName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String transactionId,  String chequeNumber,  String chequeType,  String? depositedBankId,  String? issuedBankId,  String issueDate,  String? dueDate,  double amount,  String status,  String transactionType,  String? partyName,  String? bankName,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ChequeEntity() when $default != null:
return $default(_that.id,_that.transactionId,_that.chequeNumber,_that.chequeType,_that.depositedBankId,_that.issuedBankId,_that.issueDate,_that.dueDate,_that.amount,_that.status,_that.transactionType,_that.partyName,_that.bankName,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ChequeEntity implements ChequeEntity {
  const _ChequeEntity({required this.id, required this.transactionId, required this.chequeNumber, required this.chequeType, this.depositedBankId, this.issuedBankId, required this.issueDate, this.dueDate, required this.amount, required this.status, required this.transactionType, this.partyName, this.bankName, this.createdAt, this.updatedAt});
  

@override final  String id;
@override final  String transactionId;
@override final  String chequeNumber;
@override final  String chequeType;
// received or issued
@override final  String? depositedBankId;
@override final  String? issuedBankId;
@override final  String issueDate;
@override final  String? dueDate;
@override final  double amount;
@override final  String status;
@override final  String transactionType;
@override final  String? partyName;
@override final  String? bankName;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ChequeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChequeEntityCopyWith<_ChequeEntity> get copyWith => __$ChequeEntityCopyWithImpl<_ChequeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChequeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.chequeType, chequeType) || other.chequeType == chequeType)&&(identical(other.depositedBankId, depositedBankId) || other.depositedBankId == depositedBankId)&&(identical(other.issuedBankId, issuedBankId) || other.issuedBankId == issuedBankId)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionType, transactionType) || other.transactionType == transactionType)&&(identical(other.partyName, partyName) || other.partyName == partyName)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,transactionId,chequeNumber,chequeType,depositedBankId,issuedBankId,issueDate,dueDate,amount,status,transactionType,partyName,bankName,createdAt,updatedAt);

@override
String toString() {
  return 'ChequeEntity(id: $id, transactionId: $transactionId, chequeNumber: $chequeNumber, chequeType: $chequeType, depositedBankId: $depositedBankId, issuedBankId: $issuedBankId, issueDate: $issueDate, dueDate: $dueDate, amount: $amount, status: $status, transactionType: $transactionType, partyName: $partyName, bankName: $bankName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ChequeEntityCopyWith<$Res> implements $ChequeEntityCopyWith<$Res> {
  factory _$ChequeEntityCopyWith(_ChequeEntity value, $Res Function(_ChequeEntity) _then) = __$ChequeEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String transactionId, String chequeNumber, String chequeType, String? depositedBankId, String? issuedBankId, String issueDate, String? dueDate, double amount, String status, String transactionType, String? partyName, String? bankName, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$ChequeEntityCopyWithImpl<$Res>
    implements _$ChequeEntityCopyWith<$Res> {
  __$ChequeEntityCopyWithImpl(this._self, this._then);

  final _ChequeEntity _self;
  final $Res Function(_ChequeEntity) _then;

/// Create a copy of ChequeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? transactionId = null,Object? chequeNumber = null,Object? chequeType = null,Object? depositedBankId = freezed,Object? issuedBankId = freezed,Object? issueDate = null,Object? dueDate = freezed,Object? amount = null,Object? status = null,Object? transactionType = null,Object? partyName = freezed,Object? bankName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ChequeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,chequeNumber: null == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String,chequeType: null == chequeType ? _self.chequeType : chequeType // ignore: cast_nullable_to_non_nullable
as String,depositedBankId: freezed == depositedBankId ? _self.depositedBankId : depositedBankId // ignore: cast_nullable_to_non_nullable
as String?,issuedBankId: freezed == issuedBankId ? _self.issuedBankId : issuedBankId // ignore: cast_nullable_to_non_nullable
as String?,issueDate: null == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as String,partyName: freezed == partyName ? _self.partyName : partyName // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
