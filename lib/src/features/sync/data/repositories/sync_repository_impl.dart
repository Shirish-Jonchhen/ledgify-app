import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/errors/app_error.dart';
import '../../../../core/helper/database_helper.dart';
import '../../../../core/helper/storage_helper.dart';
import '../../domain/entities/sync_query_model.dart';
import '../../domain/entities/sync_response.dart';
import '../../domain/repositories/sync_repository.dart';

class SyncRepositoryImpl implements SyncRepository {
  final Dio _dio;

  SyncRepositoryImpl(this._dio);

  @override
  Future<Either<AppError, SyncResponse>> syncDatabase({
    String? lastSyncedAt,
  }) async {
    try {
      final token = await StorageHelper.getToken();
      final headers = Map<String, dynamic>.from(_dio.options.headers);
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      // 1. Fetch pending queries from DB (lightweight, stays on main thread)
      final pendingQueriesRows = await DatabaseHelper.query(
        'sync_queries',
        where: 'status = ?',
        whereArgs: ['PENDING'],
      );

      // 2. Run ENTIRE sync operation in a separate isolate
      final isolateResult = await _runSyncInIsolate(
        baseUrl: _dio.options.baseUrl,
        headers: headers,
        lastSyncedAt: lastSyncedAt,
        pendingRows: pendingQueriesRows,
      );

      if (isolateResult['error'] != null) {
        return Left(
          AppError.serverError(message: isolateResult['error'] as String),
        );
      }

      final syncResponse = isolateResult['response'] as SyncResponse;
      final pendingQueryIds = isolateResult['ids'] as List<String>;

      // 3. Apply changes to database (DB operations on main thread)
      await _applyServerChanges(syncResponse);

      // 4. Remove synced queries
      if (pendingQueryIds.isNotEmpty) {
        await _removePendingQueries(pendingQueryIds);
      }

      // 5. Save timestamp
      await StorageHelper.saveLastSyncTimestamp(syncResponse.serverTimestamp);

      return Right(syncResponse);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  /// Runs the entire sync (payload prep + HTTP request + response parsing) in isolate
  Future<Map<String, dynamic>> _runSyncInIsolate({
    required String baseUrl,
    required Map<String, dynamic> headers,
    required String? lastSyncedAt,
    required List<Map<String, dynamic>> pendingRows,
  }) async {
    final receivePort = ReceivePort();

    await Isolate.spawn(
      _syncIsolateEntry,
      _SyncIsolateParams(
        sendPort: receivePort.sendPort,
        baseUrl: baseUrl,
        headers: headers.map((k, v) => MapEntry(k, v?.toString() ?? '')),
        lastSyncedAt: lastSyncedAt,
        pendingRows: pendingRows,
      ),
    );

    final result = await receivePort.first as Map<String, dynamic>;
    return result;
  }

  Future<void> _removePendingQueries(List<String> ids) async {
    if (ids.isEmpty) return;
    final placeholders = ids.map((_) => '?').join(', ');
    await DatabaseHelper.delete(
      'sync_queries',
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );
  }

  Future<void> _applyServerChanges(SyncResponse response) async {
    for (final changeEntry in response.changes.entries) {
      final table = changeEntry.key;
      final change = changeEntry.value;

      for (final row in change.rows) {
        await DatabaseHelper.insert(table, row);
      }

      for (final id in change.deleted) {
        await DatabaseHelper.delete(table, where: 'id = ?', whereArgs: [id]);
      }
    }
  }
}

// ===========================================================================
// ISOLATE ENTRY POINT AND HELPERS (must be top-level or static)
// ===========================================================================

class _SyncIsolateParams {
  final SendPort sendPort;
  final String baseUrl;
  final Map<String, String> headers;
  final String? lastSyncedAt;
  final List<Map<String, dynamic>> pendingRows;

  _SyncIsolateParams({
    required this.sendPort,
    required this.baseUrl,
    required this.headers,
    required this.lastSyncedAt,
    required this.pendingRows,
  });
}

/// This runs entirely in a background isolate - no UI thread blocking!
Future<void> _syncIsolateEntry(_SyncIsolateParams params) async {
  try {
    // 1. Parse pending rows into SyncQueryModel (CPU intensive for large payloads)
    final queries = params.pendingRows
        .map((row) => SyncQueryModel.fromMap(row))
        .toList();
    final ids = queries.map((q) => q.id).toList();

    // 2. Build payload (includes base64 encoding of BLOBs)
    final payload = {
      'last_synced_at': params.lastSyncedAt,
      'queries': queries.map((query) => query.toPayload()).toList(),
    };

    // 3. Create a fresh Dio instance for this isolate (Dio is NOT safe to share across isolates)
    final dio = Dio(
      BaseOptions(
        baseUrl: params.baseUrl,
        headers: params.headers,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 120), // Longer for BLOB uploads
      ),
    );

    // 4. Make the HTTP request (this is where the freeze was happening)
    final response = await dio.post('/sync', data: payload);

    // 5. Parse response (CPU intensive for large responses)
    final syncResponse = SyncResponse.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );

    // 6. Normalize binary data (base64 decode)
    for (final tableEntry in syncResponse.changes.entries) {
      for (final row in tableEntry.value.rows) {
        _normalizeBinaryInRow(row);
      }
    }

    // 7. Send result back to main isolate
    params.sendPort.send({'response': syncResponse, 'ids': ids, 'error': null});
  } catch (e) {
    params.sendPort.send({
      'response': null,
      'ids': <String>[],
      'error': e.toString(),
    });
  }
}

void _normalizeBinaryInRow(Map<String, dynamic> row) {
  for (final key in row.keys.toList()) {
    final value = row[key];
    if (value is String && value.startsWith('BINARY_BASE64:')) {
      try {
        final base64Part = value.replaceFirst('BINARY_BASE64:', '');
        row[key] = base64Decode(base64Part);
      } catch (e) {
        print('Failed to decode binary field $key: $e');
      }
    } else if (value is List &&
        (key == 'photos' || key == 'avatar') &&
        value.isNotEmpty &&
        value.first is int) {
      // Legacy support for plain number arrays
      row[key] = Uint8List.fromList(List<int>.from(value));
    }
  }
}
