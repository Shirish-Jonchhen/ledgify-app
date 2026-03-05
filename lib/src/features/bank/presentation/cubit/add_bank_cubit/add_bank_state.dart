enum AddBankStatus { initial, loading, success, failure }

class AddBankState {
  const AddBankState({
    required this.status,
    this.message,
  });

  final AddBankStatus status;
  final String? message;

  factory AddBankState.initial() => const AddBankState(status: AddBankStatus.initial);

  AddBankState copyWith({
    AddBankStatus? status,
    String? message,
  }) {
    return AddBankState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
