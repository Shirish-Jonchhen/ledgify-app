import '../../../domain/entities/bank_entity.dart';

enum BankStatus { initial, loading, success, failure }

class BankState {
  const BankState({
    required this.status,
    this.banks = const [],
    this.message,
  });

  final BankStatus status;
  final List<BankEntity> banks;
  final String? message;

  BankState copyWith({
    BankStatus? status,
    List<BankEntity>? banks,
    String? message,
  }) {
    return BankState(
      status: status ?? this.status,
      banks: banks ?? this.banks,
      message: message ?? this.message,
    );
  }

  factory BankState.initial() => const BankState(status: BankStatus.initial);
}
