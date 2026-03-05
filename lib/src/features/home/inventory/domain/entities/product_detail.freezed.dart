// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductDetail {

 ProductEntity get product; List<ProductUnitDetail> get units;
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailCopyWith<ProductDetail> get copyWith => _$ProductDetailCopyWithImpl<ProductDetail>(this as ProductDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetail&&(identical(other.product, product) || other.product == product)&&const DeepCollectionEquality().equals(other.units, units));
}


@override
int get hashCode => Object.hash(runtimeType,product,const DeepCollectionEquality().hash(units));

@override
String toString() {
  return 'ProductDetail(product: $product, units: $units)';
}


}

/// @nodoc
abstract mixin class $ProductDetailCopyWith<$Res>  {
  factory $ProductDetailCopyWith(ProductDetail value, $Res Function(ProductDetail) _then) = _$ProductDetailCopyWithImpl;
@useResult
$Res call({
 ProductEntity product, List<ProductUnitDetail> units
});


$ProductEntityCopyWith<$Res> get product;

}
/// @nodoc
class _$ProductDetailCopyWithImpl<$Res>
    implements $ProductDetailCopyWith<$Res> {
  _$ProductDetailCopyWithImpl(this._self, this._then);

  final ProductDetail _self;
  final $Res Function(ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? units = null,}) {
  return _then(_self.copyWith(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductEntity,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as List<ProductUnitDetail>,
  ));
}
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductEntityCopyWith<$Res> get product {
  
  return $ProductEntityCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetail].
extension ProductDetailPatterns on ProductDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( ProductDetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductDetailModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( ProductDetailModel value)  $default,){
final _that = this;
switch (_that) {
case ProductDetailModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( ProductDetailModel value)?  $default,){
final _that = this;
switch (_that) {
case ProductDetailModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductEntity product,  List<ProductUnitDetail> units)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductDetailModel() when $default != null:
return $default(_that.product,_that.units);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductEntity product,  List<ProductUnitDetail> units)  $default,) {final _that = this;
switch (_that) {
case ProductDetailModel():
return $default(_that.product,_that.units);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductEntity product,  List<ProductUnitDetail> units)?  $default,) {final _that = this;
switch (_that) {
case ProductDetailModel() when $default != null:
return $default(_that.product,_that.units);case _:
  return null;

}
}

}

/// @nodoc


class ProductDetailModel extends ProductDetail {
  const ProductDetailModel({required this.product, required final  List<ProductUnitDetail> units}): _units = units,super._();
  

@override final  ProductEntity product;
 final  List<ProductUnitDetail> _units;
@override List<ProductUnitDetail> get units {
  if (_units is EqualUnmodifiableListView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_units);
}


/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailModelCopyWith<ProductDetailModel> get copyWith => _$ProductDetailModelCopyWithImpl<ProductDetailModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailModel&&(identical(other.product, product) || other.product == product)&&const DeepCollectionEquality().equals(other._units, _units));
}


@override
int get hashCode => Object.hash(runtimeType,product,const DeepCollectionEquality().hash(_units));

@override
String toString() {
  return 'ProductDetail(product: $product, units: $units)';
}


}

/// @nodoc
abstract mixin class $ProductDetailModelCopyWith<$Res> implements $ProductDetailCopyWith<$Res> {
  factory $ProductDetailModelCopyWith(ProductDetailModel value, $Res Function(ProductDetailModel) _then) = _$ProductDetailModelCopyWithImpl;
@override @useResult
$Res call({
 ProductEntity product, List<ProductUnitDetail> units
});


@override $ProductEntityCopyWith<$Res> get product;

}
/// @nodoc
class _$ProductDetailModelCopyWithImpl<$Res>
    implements $ProductDetailModelCopyWith<$Res> {
  _$ProductDetailModelCopyWithImpl(this._self, this._then);

  final ProductDetailModel _self;
  final $Res Function(ProductDetailModel) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? units = null,}) {
  return _then(ProductDetailModel(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductEntity,units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as List<ProductUnitDetail>,
  ));
}

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductEntityCopyWith<$Res> get product {
  
  return $ProductEntityCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

/// @nodoc
mixin _$ProductUnitDetail {

 String get id; String get productId; String get unitId; double get factor; double get costPrice; double get sellingPrice; bool get isPrimary;
/// Create a copy of ProductUnitDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductUnitDetailCopyWith<ProductUnitDetail> get copyWith => _$ProductUnitDetailCopyWithImpl<ProductUnitDetail>(this as ProductUnitDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductUnitDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.factor, factor) || other.factor == factor)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary));
}


@override
int get hashCode => Object.hash(runtimeType,id,productId,unitId,factor,costPrice,sellingPrice,isPrimary);

@override
String toString() {
  return 'ProductUnitDetail(id: $id, productId: $productId, unitId: $unitId, factor: $factor, costPrice: $costPrice, sellingPrice: $sellingPrice, isPrimary: $isPrimary)';
}


}

/// @nodoc
abstract mixin class $ProductUnitDetailCopyWith<$Res>  {
  factory $ProductUnitDetailCopyWith(ProductUnitDetail value, $Res Function(ProductUnitDetail) _then) = _$ProductUnitDetailCopyWithImpl;
@useResult
$Res call({
 String id, String productId, String unitId, double factor, double costPrice, double sellingPrice, bool isPrimary
});




}
/// @nodoc
class _$ProductUnitDetailCopyWithImpl<$Res>
    implements $ProductUnitDetailCopyWith<$Res> {
  _$ProductUnitDetailCopyWithImpl(this._self, this._then);

  final ProductUnitDetail _self;
  final $Res Function(ProductUnitDetail) _then;

/// Create a copy of ProductUnitDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? unitId = null,Object? factor = null,Object? costPrice = null,Object? sellingPrice = null,Object? isPrimary = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,factor: null == factor ? _self.factor : factor // ignore: cast_nullable_to_non_nullable
as double,costPrice: null == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as double,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as double,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductUnitDetail].
extension ProductUnitDetailPatterns on ProductUnitDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( ProductUnitDetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductUnitDetailModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( ProductUnitDetailModel value)  $default,){
final _that = this;
switch (_that) {
case ProductUnitDetailModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( ProductUnitDetailModel value)?  $default,){
final _that = this;
switch (_that) {
case ProductUnitDetailModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String productId,  String unitId,  double factor,  double costPrice,  double sellingPrice,  bool isPrimary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductUnitDetailModel() when $default != null:
return $default(_that.id,_that.productId,_that.unitId,_that.factor,_that.costPrice,_that.sellingPrice,_that.isPrimary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String productId,  String unitId,  double factor,  double costPrice,  double sellingPrice,  bool isPrimary)  $default,) {final _that = this;
switch (_that) {
case ProductUnitDetailModel():
return $default(_that.id,_that.productId,_that.unitId,_that.factor,_that.costPrice,_that.sellingPrice,_that.isPrimary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String productId,  String unitId,  double factor,  double costPrice,  double sellingPrice,  bool isPrimary)?  $default,) {final _that = this;
switch (_that) {
case ProductUnitDetailModel() when $default != null:
return $default(_that.id,_that.productId,_that.unitId,_that.factor,_that.costPrice,_that.sellingPrice,_that.isPrimary);case _:
  return null;

}
}

}

/// @nodoc


class ProductUnitDetailModel extends ProductUnitDetail {
  const ProductUnitDetailModel({required this.id, required this.productId, required this.unitId, required this.factor, required this.costPrice, required this.sellingPrice, required this.isPrimary}): super._();
  

@override final  String id;
@override final  String productId;
@override final  String unitId;
@override final  double factor;
@override final  double costPrice;
@override final  double sellingPrice;
@override final  bool isPrimary;

/// Create a copy of ProductUnitDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductUnitDetailModelCopyWith<ProductUnitDetailModel> get copyWith => _$ProductUnitDetailModelCopyWithImpl<ProductUnitDetailModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductUnitDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.factor, factor) || other.factor == factor)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary));
}


@override
int get hashCode => Object.hash(runtimeType,id,productId,unitId,factor,costPrice,sellingPrice,isPrimary);

@override
String toString() {
  return 'ProductUnitDetail(id: $id, productId: $productId, unitId: $unitId, factor: $factor, costPrice: $costPrice, sellingPrice: $sellingPrice, isPrimary: $isPrimary)';
}


}

/// @nodoc
abstract mixin class $ProductUnitDetailModelCopyWith<$Res> implements $ProductUnitDetailCopyWith<$Res> {
  factory $ProductUnitDetailModelCopyWith(ProductUnitDetailModel value, $Res Function(ProductUnitDetailModel) _then) = _$ProductUnitDetailModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String productId, String unitId, double factor, double costPrice, double sellingPrice, bool isPrimary
});




}
/// @nodoc
class _$ProductUnitDetailModelCopyWithImpl<$Res>
    implements $ProductUnitDetailModelCopyWith<$Res> {
  _$ProductUnitDetailModelCopyWithImpl(this._self, this._then);

  final ProductUnitDetailModel _self;
  final $Res Function(ProductUnitDetailModel) _then;

/// Create a copy of ProductUnitDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? unitId = null,Object? factor = null,Object? costPrice = null,Object? sellingPrice = null,Object? isPrimary = null,}) {
  return _then(ProductUnitDetailModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,factor: null == factor ? _self.factor : factor // ignore: cast_nullable_to_non_nullable
as double,costPrice: null == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as double,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as double,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
