import 'dart:io';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// ---------------------------------------------------------------------------
/// 🧠 SessionManager — handles login state and database lifecycle
/// ---------------------------------------------------------------------------
class SessionManager {
  static Database? _db;

  /// Get the active database instance or open it if closed
  static Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    _db = await _openDatabase();
    return _db!;
  }

  /// Check if user is logged in (DB exists)
  static Future<bool> isLoggedIn() async {
    final path = join(await getDatabasesPath(), 'exported.db');
    final hasAccessToken = await StorageHelper.hasAccessToken;
    if (!await File(path).exists() || !hasAccessToken) {
      return false;
    }
    return await _hasNonSystemTables();
  }

  /// Open database connection
  static Future<Database> _openDatabase() async {
    final dbPath = join(await getDatabasesPath(), 'exported.db');
    final dbFile = File(dbPath);
    if (!await dbFile.exists()) {
      throw Exception('Database file not found at $dbPath');
    }
    return await openDatabase(
      dbPath,
      version: 1,
      onOpen: (db) async {
        try {
          final columns = await db.rawQuery("PRAGMA table_info(transactions)");
          final hasPhoto = columns.any((col) => col['name'] == 'photo');
          if (!hasPhoto) {
            await db.execute("ALTER TABLE transactions ADD COLUMN photo BLOB");
          }

          final userColumns = await db.rawQuery("PRAGMA table_info(users)");
          if (userColumns.isNotEmpty) {
            final hasAvatar = userColumns.any((col) => col['name'] == 'avatar');
            if (!hasAvatar) {
              await db.execute("ALTER TABLE users ADD COLUMN avatar BLOB");
            }
          }

          final orgColumns = await db.rawQuery(
            "PRAGMA table_info(organizations)",
          );
          if (orgColumns.isNotEmpty) {
            final hasContact = orgColumns.any(
              (col) => col['name'] == 'contact',
            );
            if (!hasContact) {
              await db.execute(
                "ALTER TABLE organizations ADD COLUMN contact TEXT",
              );
            }
          }

          final partyColumns = await db.rawQuery("PRAGMA table_info(parties)");
          if (partyColumns.isNotEmpty) {
            final hasIsSystem = partyColumns.any(
              (col) => col['name'] == 'is_system',
            );
            if (!hasIsSystem) {
              await db.execute(
                "ALTER TABLE parties ADD COLUMN is_system INTEGER DEFAULT 0",
              );
            }
          }
        } catch (e) {
          print("Migration error: $e");
        }
      },
    );
  }

  /// Close the DB connection
  static Future<void> closeDatabase() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
      _db = null;
    }
  }

  /// Delete the database (for logout or reset)
  static Future<void> deleteDatabaseFile() async {
    await closeDatabase();
    final path = join(await getDatabasesPath(), 'exported.db');
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  /// ✅ Check if the logged-in user is a NEW USER
  static Future<bool> isNewUser() async {
    final db = await database;

    // Get the first user
    final users = await db.query('users', limit: 1);
    if (users.isEmpty) return false;

    final String userName = (users.first['name'] ?? '').toString();

    // Get organizations for this user
    final orgs = await db.query(
      'organizations',
      where: 'owner_id = ?',
      whereArgs: [users.first['id']],
    );

    final firstOrgName = orgs.isNotEmpty
        ? (orgs.first['name'] ?? '').toString()
        : '';
    print("NEW USER: $userName ${orgs.length} $firstOrgName");

    final isSingleDefaultOrg =
        orgs.length == 1 &&
        (orgs.first['name'] ?? '').toString().toUpperCase() ==
            'DEFAULT ORGANIZATION';

    return userName.toUpperCase() == 'NEW USER' && isSingleDefaultOrg;
  }

  static Future<bool> _hasNonSystemTables() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT COUNT(*) as table_count
      FROM sqlite_master
      WHERE type = 'table' AND name NOT LIKE 'sqlite_%'
    ''');
    final count = result.first['table_count'];
    print("Table count");
    print(result);
    if (count is int) {
      return count > 1;
    }
    if (count is String) {
      return (int.tryParse(count) ?? 0) > 0;
    }
    return false;
  }
}
