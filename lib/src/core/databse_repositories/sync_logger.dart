import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:ledgify/src/features/sync/presentation/service/sync_service.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import '../helper/database_helper.dart';
import '../utils/session_manager.dart';
import '../di/injection.dart';

class SyncLogger {
  static const Duration _debounceDuration = Duration(seconds: 2);
  static const Duration _photoDebounceDuration = Duration(seconds: 3);
  static Timer? _debounceTimer;

  static Future<void> log({
    required String tableName,
    required String operation,
    Map<String, dynamic>? values,
    Map<String, dynamic>? whereArgs,
    Transaction? txn,
    bool triggerSync = true,
  }) async {
    final db = txn ?? await SessionManager.database;

    final queryId = const Uuid().v4();
    final hasBinaryPayload = values != null && _containsBinary(values);
    final safeValues = values != null ? _sanitizeForJson(values) : null;
    final safeWhereArgs = whereArgs != null
        ? _sanitizeForJson(whereArgs)
        : null;
    await db.insert('sync_queries', {
      'id': queryId,
      'table_name': tableName,
      'operation': operation,
      'query_values': safeValues != null ? jsonEncode(safeValues) : null,
      'where_args': safeWhereArgs != null ? jsonEncode(safeWhereArgs) : null,
      'status': 'PENDING',
      'created_at': DateTime.now().toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    });

    print(
      'SyncLogger: $operation logged for $tableName (values=${values ?? {}} whereArgs=${whereArgs ?? {}})',
    );

    if (triggerSync) {
      _triggerSync(hasBinaryPayload);
    }
  }

  static void _triggerSync([bool hasBinaryPayload = false]) {
    if (getIt.isRegistered<SyncService>()) {
      _debounceTimer?.cancel();
      final delay = hasBinaryPayload
          ? _photoDebounceDuration
          : _debounceDuration;
      _debounceTimer = Timer(delay, () {
        getIt<SyncService>().triggerSyncDetached();
      });
    }
  }

  static void triggerSync() => _triggerSync();

  static dynamic _sanitizeForJson(dynamic value) {
    if (value is Uint8List) {
      return "BINARY_BASE64:${base64Encode(value)}";
    }
    if (value is Map) {
      return value.map((key, val) => MapEntry(key, _sanitizeForJson(val)));
    }
    if (value is List) {
      return value.map(_sanitizeForJson).toList();
    }
    return value;
  }

  static bool _containsBinary(dynamic value) {
    if (value is Uint8List) return true;
    if (value is List) {
      for (final item in value) {
        if (_containsBinary(item)) return true;
      }
    }
    if (value is Map) {
      for (final item in value.values) {
        if (_containsBinary(item)) return true;
      }
    }
    return false;
  }
}
