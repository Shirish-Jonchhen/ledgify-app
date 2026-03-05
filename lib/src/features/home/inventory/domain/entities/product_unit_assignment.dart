class ProductUnitAssignment {
  ProductUnitAssignment({
    required this.unitId,
    required this.factor,
    required this.costPrice,
    required this.sellingPrice,
    this.isPrimary = false,
  });

  final String unitId;
  final double factor;
  final double costPrice;
  final double sellingPrice;
  final bool isPrimary;
}
