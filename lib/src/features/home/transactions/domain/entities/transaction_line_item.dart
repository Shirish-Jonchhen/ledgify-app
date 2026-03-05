class TransactionLineItem {
  const TransactionLineItem({
    required this.id,
    required this.transactionId,
    this.productId,
    this.productName,
    this.unitId,
    this.unitName,
    required this.quantity,
    this.unitPrice,
    this.totalPrice,
    this.factor,
    this.discount,
  });

  final String id;
  final String transactionId;
  final String? productId;
  final String? productName;
  final String? unitId;
  final String? unitName;
  final double quantity;
  final double? unitPrice;
  final double? totalPrice;
  final double? factor;
  final double? discount;

  @override
  String toString() =>
      'TransactionLineItem(id: $id, product: $productName, quantity: $quantity)';
}
