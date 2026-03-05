// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'party_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PartyEntity {

 String get id; String get name; String? get phoneNumber; String? get address; String? get taxInfo; double get balance; double get openingBalance; bool get isSystem; String? get organizationId;
/// Create a copy of PartyEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyEntityCopyWith<PartyEntity> get copyWith => _$PartyEntityCopyWithImpl<PartyEntity>(this as PartyEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.address, address) || other.address == address)&&(identical(other.taxInfo, taxInfo) || other.taxInfo == taxInfo)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,phoneNumber,address,taxInfo,balance,openingBalance,isSystem,organizationId);

@override
String toString() {
  return 'PartyEntity(id: $id, name: $name, phoneNumber: $phoneNumber, address: $address, taxInfo: $taxInfo, balance: $balance, openingBalance: $openingBalance, isSystem: $isSystem, organizationId: $organizationId)';
}


}

/// @nodoc
abstract mixin class $PartyEntityCopyWith<$Res>  {
  factory $PartyEntityCopyWith(PartyEntity value, $Res Function(PartyEntity) _then) = _$PartyEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? phoneNumber, String? address, String? taxInfo, double balance, double openingBalance, bool isSystem, String? organizationId
});




}
/// @nodoc
class _$PartyEntityCopyWithImpl<$Res>
    implements $PartyEntityCopyWith<$Res> {
  _$PartyEntityCopyWithImpl(this._self, this._then);

  final PartyEntity _self;
  final $Res Function(PartyEntity) _then;

/// Create a copy of PartyEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phoneNumber = freezed,Object? address = freezed,Object? taxInfo = freezed,Object? balance = null,Object? openingBalance = null,Object? isSystem = null,Object? organizationId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,taxInfo: freezed == taxInfo ? _self.taxInfo : taxInfo // ignore: cast_nullable_to_non_nullable
as String?,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as double,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyEntity].
extension PartyEntityPatterns on PartyEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PartyEntityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PartyEntityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PartyEntityModel value)  $default,){
final _that = this;
switch (_that) {
case PartyEntityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PartyEntityModel value)?  $default,){
final _that = this;
switch (_that) {
case PartyEntityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? phoneNumber,  String? address,  String? taxInfo,  double balance,  double openingBalance,  bool isSystem,  String? organizationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PartyEntityModel() when $default != null:
return $default(_that.id,_that.name,_that.phoneNumber,_that.address,_that.taxInfo,_that.balance,_that.openingBalance,_that.isSystem,_that.organizationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? phoneNumber,  String? address,  String? taxInfo,  double balance,  double openingBalance,  bool isSystem,  String? organizationId)  $default,) {final _that = this;
switch (_that) {
case PartyEntityModel():
return $default(_that.id,_that.name,_that.phoneNumber,_that.address,_that.taxInfo,_that.balance,_that.openingBalance,_that.isSystem,_that.organizationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? phoneNumber,  String? address,  String? taxInfo,  double balance,  double openingBalance,  bool isSystem,  String? organizationId)?  $default,) {final _that = this;
switch (_that) {
case PartyEntityModel() when $default != null:
return $default(_that.id,_that.name,_that.phoneNumber,_that.address,_that.taxInfo,_that.balance,_that.openingBalance,_that.isSystem,_that.organizationId);case _:
  return null;

}
}

}

/// @nodoc


class PartyEntityModel extends PartyEntity {
  const PartyEntityModel({required this.id, required this.name, this.phoneNumber, this.address, this.taxInfo, required this.balance, required this.openingBalance, this.isSystem = false, this.organizationId}): super._();
  

@override final  String id;
@override final  String name;
@override final  String? phoneNumber;
@override final  String? address;
@override final  String? taxInfo;
@override final  double balance;
@override final  double openingBalance;
@override@JsonKey() final  bool isSystem;
@override final  String? organizationId;

/// Create a copy of PartyEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyEntityModelCopyWith<PartyEntityModel> get copyWith => _$PartyEntityModelCopyWithImpl<PartyEntityModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyEntityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.address, address) || other.address == address)&&(identical(other.taxInfo, taxInfo) || other.taxInfo == taxInfo)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,phoneNumber,address,taxInfo,balance,openingBalance,isSystem,organizationId);

@override
String toString() {
  return 'PartyEntity(id: $id, name: $name, phoneNumber: $phoneNumber, address: $address, taxInfo: $taxInfo, balance: $balance, openingBalance: $openingBalance, isSystem: $isSystem, organizationId: $organizationId)';
}


}

/// @nodoc
abstract mixin class $PartyEntityModelCopyWith<$Res> implements $PartyEntityCopyWith<$Res> {
  factory $PartyEntityModelCopyWith(PartyEntityModel value, $Res Function(PartyEntityModel) _then) = _$PartyEntityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? phoneNumber, String? address, String? taxInfo, double balance, double openingBalance, bool isSystem, String? organizationId
});




}
/// @nodoc
class _$PartyEntityModelCopyWithImpl<$Res>
    implements $PartyEntityModelCopyWith<$Res> {
  _$PartyEntityModelCopyWithImpl(this._self, this._then);

  final PartyEntityModel _self;
  final $Res Function(PartyEntityModel) _then;

/// Create a copy of PartyEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phoneNumber = freezed,Object? address = freezed,Object? taxInfo = freezed,Object? balance = null,Object? openingBalance = null,Object? isSystem = null,Object? organizationId = freezed,}) {
  return _then(PartyEntityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,taxInfo: freezed == taxInfo ? _self.taxInfo : taxInfo // ignore: cast_nullable_to_non_nullable
as String?,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance // ignore: cast_nullable_to_non_nullable
as double,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
