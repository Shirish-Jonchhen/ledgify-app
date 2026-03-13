// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductEntity {

 String get id; String get name; String? get organizationId; String? get type; double? get defaultSellingPrice; double? get costPrice; String? get unitId; double? get unitFactor; double? get stock; double? get lowStockLimit; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ProductEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductEntityCopyWith<ProductEntity> get copyWith => _$ProductEntityCopyWithImpl<ProductEntity>(this as ProductEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.defaultSellingPrice, defaultSellingPrice) || other.defaultSellingPrice == defaultSellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.lowStockLimit, lowStockLimit) || other.lowStockLimit == lowStockLimit)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,organizationId,type,defaultSellingPrice,costPrice,unitId,unitFactor,stock,lowStockLimit,createdAt,updatedAt);

@override
String toString() {
  return 'ProductEntity(id: $id, name: $name, organizationId: $organizationId, type: $type, defaultSellingPrice: $defaultSellingPrice, costPrice: $costPrice, unitId: $unitId, unitFactor: $unitFactor, stock: $stock, lowStockLimit: $lowStockLimit, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ProductEntityCopyWith<$Res>  {
  factory $ProductEntityCopyWith(ProductEntity value, $Res Function(ProductEntity) _then) = _$ProductEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? organizationId, String? type, double? defaultSellingPrice, double? costPrice, String? unitId, double? unitFactor, double? stock, double? lowStockLimit, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ProductEntityCopyWithImpl<$Res>
    implements $ProductEntityCopyWith<$Res> {
  _$ProductEntityCopyWithImpl(this._self, this._then);

  final ProductEntity _self;
  final $Res Function(ProductEntity) _then;

/// Create a copy of ProductEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? organizationId = freezed,Object? type = freezed,Object? defaultSellingPrice = freezed,Object? costPrice = freezed,Object? unitId = freezed,Object? unitFactor = freezed,Object? stock = freezed,Object? lowStockLimit = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,defaultSellingPrice: freezed == defaultSellingPrice ? _self.defaultSellingPrice : defaultSellingPrice // ignore: cast_nullable_to_non_nullable
as double?,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as double?,unitId: freezed == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as double?,stock: freezed == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as double?,lowStockLimit: freezed == lowStockLimit ? _self.lowStockLimit : lowStockLimit // ignore: cast_nullable_to_non_nullable
as double?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductEntity].
extension ProductEntityPatterns on ProductEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( ProductEntityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductEntityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( ProductEntityModel value)  $default,){
final _that = this;
switch (_that) {
case ProductEntityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( ProductEntityModel value)?  $default,){
final _that = this;
switch (_that) {
case ProductEntityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? organizationId,  String? type,  double? defaultSellingPrice,  double? costPrice,  String? unitId,  double? unitFactor,  double? stock,  double? lowStockLimit,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductEntityModel() when $default != null:
return $default(_that.id,_that.name,_that.organizationId,_that.type,_that.defaultSellingPrice,_that.costPrice,_that.unitId,_that.unitFactor,_that.stock,_that.lowStockLimit,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? organizationId,  String? type,  double? defaultSellingPrice,  double? costPrice,  String? unitId,  double? unitFactor,  double? stock,  double? lowStockLimit,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case ProductEntityModel():
return $default(_that.id,_that.name,_that.organizationId,_that.type,_that.defaultSellingPrice,_that.costPrice,_that.unitId,_that.unitFactor,_that.stock,_that.lowStockLimit,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? organizationId,  String? type,  double? defaultSellingPrice,  double? costPrice,  String? unitId,  double? unitFactor,  double? stock,  double? lowStockLimit,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case ProductEntityModel() when $default != null:
return $default(_that.id,_that.name,_that.organizationId,_that.type,_that.defaultSellingPrice,_that.costPrice,_that.unitId,_that.unitFactor,_that.stock,_that.lowStockLimit,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class ProductEntityModel extends ProductEntity {
  const ProductEntityModel({required this.id, required this.name, this.organizationId, this.type, this.defaultSellingPrice, this.costPrice, this.unitId, this.unitFactor, this.stock, this.lowStockLimit, this.createdAt, this.updatedAt}): super._();
  

@override final  String id;
@override final  String name;
@override final  String? organizationId;
@override final  String? type;
@override final  double? defaultSellingPrice;
@override final  double? costPrice;
@override final  String? unitId;
@override final  double? unitFactor;
@override final  double? stock;
@override final  double? lowStockLimit;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ProductEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductEntityModelCopyWith<ProductEntityModel> get copyWith => _$ProductEntityModelCopyWithImpl<ProductEntityModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductEntityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.defaultSellingPrice, defaultSellingPrice) || other.defaultSellingPrice == defaultSellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.unitFactor, unitFactor) || other.unitFactor == unitFactor)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.lowStockLimit, lowStockLimit) || other.lowStockLimit == lowStockLimit)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,organizationId,type,defaultSellingPrice,costPrice,unitId,unitFactor,stock,lowStockLimit,createdAt,updatedAt);

@override
String toString() {
  return 'ProductEntity(id: $id, name: $name, organizationId: $organizationId, type: $type, defaultSellingPrice: $defaultSellingPrice, costPrice: $costPrice, unitId: $unitId, unitFactor: $unitFactor, stock: $stock, lowStockLimit: $lowStockLimit, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ProductEntityModelCopyWith<$Res> implements $ProductEntityCopyWith<$Res> {
  factory $ProductEntityModelCopyWith(ProductEntityModel value, $Res Function(ProductEntityModel) _then) = _$ProductEntityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? organizationId, String? type, double? defaultSellingPrice, double? costPrice, String? unitId, double? unitFactor, double? stock, double? lowStockLimit, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ProductEntityModelCopyWithImpl<$Res>
    implements $ProductEntityModelCopyWith<$Res> {
  _$ProductEntityModelCopyWithImpl(this._self, this._then);

  final ProductEntityModel _self;
  final $Res Function(ProductEntityModel) _then;

/// Create a copy of ProductEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? organizationId = freezed,Object? type = freezed,Object? defaultSellingPrice = freezed,Object? costPrice = freezed,Object? unitId = freezed,Object? unitFactor = freezed,Object? stock = freezed,Object? lowStockLimit = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ProductEntityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,defaultSellingPrice: freezed == defaultSellingPrice ? _self.defaultSellingPrice : defaultSellingPrice // ignore: cast_nullable_to_non_nullable
as double?,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as double?,unitId: freezed == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String?,unitFactor: freezed == unitFactor ? _self.unitFactor : unitFactor // ignore: cast_nullable_to_non_nullable
as double?,stock: freezed == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as double?,lowStockLimit: freezed == lowStockLimit ? _self.lowStockLimit : lowStockLimit // ignore: cast_nullable_to_non_nullable
as double?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
