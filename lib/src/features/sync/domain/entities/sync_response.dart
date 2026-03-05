class TableChange {
  const TableChange({
    required this.rows,
    required this.deleted,
  });

  final List<Map<String, dynamic>> rows;
  final List<String> deleted;

  factory TableChange.fromJson(Map<String, dynamic> json) {
    final rows = (json['rows'] as List<dynamic>?)
            ?.map((item) => Map<String, dynamic>.from(item as Map))
            .toList() ??
        [];
    final deleted = (json['deleted'] as List<dynamic>?)
            ?.map((item) => item.toString())
            .toList() ??
        [];
    return TableChange(rows: rows, deleted: deleted);
  }
}

class SyncResponse {
  const SyncResponse({
    required this.serverTimestamp,
    required this.changes,
  });

  final String serverTimestamp;
  final Map<String, TableChange> changes;

  factory SyncResponse.fromJson(Map<String, dynamic> json) {
    final changesMap = <String, TableChange>{};
    final rawChanges = json['changes'];
    if (rawChanges is Map<String, dynamic>) {
      rawChanges.forEach((table, payload) {
        if (payload is Map<String, dynamic>) {
          changesMap[table] = TableChange.fromJson(payload);
        }
      });
    } else if (rawChanges is List<dynamic> && rawChanges.isNotEmpty) {
      // Handle older payloads that accidentally encoded the map as a list.
      for (final entry in rawChanges) {
        if (entry is Map<String, dynamic>) {
          entry.forEach((table, payload) {
            if (payload is Map<String, dynamic>) {
              changesMap[table] = TableChange.fromJson(payload);
            }
          });
        }
      }
    }
    return SyncResponse(
      serverTimestamp: json['server_timestamp'] as String? ?? '',
      changes: changesMap,
    );
  }
}
