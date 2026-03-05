class WalletEntity {
  const WalletEntity({
    required this.id,
    required this.name,
    this.balance = 0,
    this.openingBalance = 0,
    this.isSystem = false,
    this.organizationId,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final double balance;
  final double openingBalance;
  final bool isSystem;
  final String? organizationId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  WalletEntity copyWith({
    String? name,
    double? balance,
    double? openingBalance,
    bool? isSystem,
    String? organizationId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WalletEntity(
      id: id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      openingBalance: openingBalance ?? this.openingBalance,
      isSystem: isSystem ?? this.isSystem,
      organizationId: organizationId ?? this.organizationId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
