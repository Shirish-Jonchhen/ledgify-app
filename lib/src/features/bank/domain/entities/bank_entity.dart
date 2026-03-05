class BankEntity {
  const BankEntity({
    required this.id,
    required this.name,
    this.shortName,
    this.accountName,
    this.accountNumber,
    this.balance = 0,
    this.organizationId,
    this.openingBalance = 0,
  });

  final String id;
  final String name;
  final String? shortName;
  final String? accountName;
  final String? accountNumber;
  final double balance;
  final String? organizationId;
  final double openingBalance;

  BankEntity copyWith({
    String? name,
    String? shortName,
    String? accountName,
    String? accountNumber,
    double? balance,
    String? organizationId,
    double? openingBalance,
  }) {
    return BankEntity(
      id: id,
      name: name ?? this.name,
      shortName: shortName ?? this.shortName,
      accountName: accountName ?? this.accountName,
      accountNumber: accountNumber ?? this.accountNumber,
      balance: balance ?? this.balance,
      organizationId: organizationId ?? this.organizationId,
      openingBalance: openingBalance ?? this.openingBalance,
    );
  }
}
