enum SyncStatus { initial, syncing, success, failure }

class SyncState {
  const SyncState({
    required this.status,
    this.message,
    this.timestamp,
  });

  final SyncStatus status;
  final String? message;
  final String? timestamp;

  SyncState copyWith({
    SyncStatus? status,
    String? message,
    String? timestamp,
  }) {
    return SyncState(
      status: status ?? this.status,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  static const initial = SyncState(status: SyncStatus.initial);
}
