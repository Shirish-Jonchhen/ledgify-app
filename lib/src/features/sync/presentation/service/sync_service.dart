import 'dart:async';

import '../../../../core/helper/database_helper.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/perform_sync_usecase.dart';

class SyncService {
  SyncService(this._performSyncUseCase, this._networkInfo) {
    _subscription = _networkInfo.onStatusChange.listen(_handleStatus);
  }

  final PerformSyncUseCase _performSyncUseCase;
  final NetworkInfo _networkInfo;
  StreamSubscription<bool>? _subscription;
  bool _isSyncing = false;

  Future<void> _handleStatus(bool isConnected) async {
    print('SyncService: connection changed -> $isConnected');
    if (isConnected) {
      await _syncDatabase();
    }
  }

  Future<void> triggerSync() async {
    if (!_networkInfo.isConnectedSync) return;
    print('SyncService: triggerSync requested');
    await _syncDatabase();
  }

  void triggerSyncDetached() {
    if (!_networkInfo.isConnectedSync) return;
    print('SyncService: triggerSyncDetached requested');
    scheduleMicrotask(() {
      unawaited(_syncDatabase());
    });
  }

  Completer<void>? _currentSyncCompleter;

  Future<void> _syncDatabase() async {
    // If a sync is already running, wait for it to finish.
    if (_isSyncing) {
      print('SyncService: sync already in progress, waiting for it to finish');
      await _currentSyncCompleter?.future;
      // After it finishes, we MUST start a new one because the one we waited for
      // might have missed our latest local changes.
      // We call ourselves again to actually perform the sync.
      return _syncDatabase();
    }

    _isSyncing = true;
    _currentSyncCompleter = Completer<void>();

    try {
      final pendingBefore = await DatabaseHelper.getAll('sync_queries');
      if (pendingBefore.isEmpty) {
        print('SyncService: no pending queries, skipping sync');
        return;
      }

      print('SyncService: starting sync for ${pendingBefore.length} queries');
      final result = await _performSyncUseCase(const NoParams());
      result.fold(
        (error) => print('SyncService: sync failed -> $error'),
        (_) => print('SyncService: sync succeeded'),
      );
    } catch (e) {
      print('SyncService: error during sync -> $e');
    } finally {
      _isSyncing = false;
      _currentSyncCompleter?.complete();
      _currentSyncCompleter = null;
      print('SyncService: sync cycle completed');
    }
  }

  void dispose() {
    _subscription?.cancel();
  }
}
