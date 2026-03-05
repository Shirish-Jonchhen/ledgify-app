import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_entity.freezed.dart';

@freezed
class ProductEntity with _$ProductEntity {
  const ProductEntity._();
  const factory ProductEntity({
    required String id,
    required String name,
    String? organizationId,
    String? type,
    double? defaultSellingPrice,
    double? costPrice,
    String? unitId,
    double? unitFactor,
    double? stock,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = ProductEntityModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
