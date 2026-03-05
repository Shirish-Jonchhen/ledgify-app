import '../../../domain/entities/wallet_entity.dart';

enum WalletStatus { initial, loading, success, failure }

class WalletState {
  const WalletState({
    required this.status,
    this.wallets = const [],
    this.message,
  });

  final WalletStatus status;
  final List<WalletEntity> wallets;
  final String? message;

  WalletState copyWith({
    WalletStatus? status,
    List<WalletEntity>? wallets,
    String? message,
  }) {
    return WalletState(
      status: status ?? this.status,
      wallets: wallets ?? this.wallets,
      message: message ?? this.message,
    );
  }

  factory WalletState.initial() => const WalletState(status: WalletStatus.initial);
}
