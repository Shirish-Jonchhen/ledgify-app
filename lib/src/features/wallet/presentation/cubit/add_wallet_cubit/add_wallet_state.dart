enum AddWalletStatus { initial, loading, success, failure }

class AddWalletState {
  const AddWalletState({
    required this.status,
    this.message,
  });

  final AddWalletStatus status;
  final String? message;

  factory AddWalletState.initial() =>
      const AddWalletState(status: AddWalletStatus.initial);

  AddWalletState copyWith({
    AddWalletStatus? status,
    String? message,
  }) {
    return AddWalletState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
