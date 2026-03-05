import 'product_unit_assignment.dart';

class ProductCreationPayload {
  ProductCreationPayload({
    required this.id,
    required this.name,
    this.organizationId,
    this.type,
    this.defaultSellingPrice,
    this.costPrice,
    this.stock = 0,
    required this.units,
  });

  final String id;
  final String name;
  final String? organizationId;
  final String? type;
  final double? defaultSellingPrice;
  final double? costPrice;
  final double stock;
  final List<ProductUnitAssignment> units;
}
