import 'dart:convert';

class SyncQueryModel {
  const SyncQueryModel({
    required this.id,
    required this.tableName,
    required this.operation,
    required this.values,
    required this.whereArgs,
    required this.timestamp,
  });

  final String id;
  final String tableName;
  final String operation;
  final Map<String, dynamic>? values;
  final Map<String, dynamic>? whereArgs;
  final DateTime timestamp;

  factory SyncQueryModel.fromMap(Map<String, dynamic> map) {
    final valuesJson = map['query_values'];
    final whereArgsJson = map['where_args'];
    final values = valuesJson == null ? null : jsonDecode(valuesJson as String) as Map<String, dynamic>;
    final whereArgs = whereArgsJson == null
        ? null
        : jsonDecode(whereArgsJson as String) as Map<String, dynamic>;
    final timestampString = map['updated_at'] as String?;
    return SyncQueryModel(
      id: map['id'] as String,
      tableName: map['table_name'] as String,
      operation: (map['operation'] as String).toLowerCase(),
      values: values,
      whereArgs: whereArgs,
      timestamp: timestampString != null
          ? DateTime.parse(timestampString)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toPayload() {
    return {
      'table_name': tableName,
      'operation': operation,
      'values': values,
      'where_args': whereArgs,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
