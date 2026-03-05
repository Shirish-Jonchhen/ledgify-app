import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_entity.dart';

part 'product_detail.freezed.dart';

@freezed
class ProductDetail with _$ProductDetail {
  const factory ProductDetail({
    required ProductEntity product,
    required List<ProductUnitDetail> units,
  }) = ProductDetailModel;

  const ProductDetail._();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

@freezed
class ProductUnitDetail with _$ProductUnitDetail {
  const factory ProductUnitDetail({
    required String id,
    required String productId,
    required String unitId,
    required double factor,
    required double costPrice,
    required double sellingPrice,
    required bool isPrimary,
  }) = ProductUnitDetailModel;

  const ProductUnitDetail._();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
