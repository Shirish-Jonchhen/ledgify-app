import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/app_constants.dart';


class StorageHelper {
  // 🗝️ A single, shared storage instance
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  /// 🔹 Check if app has been opened before
  static Future<bool> get hasInitiallyOpened async {
    final token = await _storage.read(key: AppConstants.initialOpen);
    if (token != null && token.isNotEmpty) {
      print('Initial open token: $token');
    } else {
      print("Token nai xaina (App not opened yet)");
    }
    return token != null && token.isNotEmpty;
  }

  /// 🔹 Save access token (session)
  static Future<void> setSession({required String token}) async {
    await _storage.write(key: AppConstants.accessToken, value: token);
  }

  /// 🔹 Save flag that app has been opened once
  static Future<void> saveInitialAppOpen() async {
    await _storage.write(key: AppConstants.initialOpen, value: 'true');
  }

  /// 🔹 Check if access token exists
  static Future<bool> get hasAccessToken async {
    final token = await _storage.read(key: AppConstants.accessToken);
    return token != null && token.isNotEmpty;
  }

  /// 🔹 Get access token
  static Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.accessToken);
  }

  static Future<void> saveUserId({required String userId})async{
    await _storage.write(key: AppConstants.userId, value: userId);
  }
  static Future<void> saveCompanyId({required String companyId})async{
    await _storage.write(key: AppConstants.companyId, value: companyId);
  }

  static Future<String?> get getUserId async {
    final userId = await _storage.read(key: AppConstants.userId);
    return userId;
  }

  static Future<String?> get getCompanyId async {
    final companyId = await _storage.read(key: AppConstants.companyId);
    return companyId;
  }

  static Future<void> saveLastSyncTimestamp(String timestamp) async {
    await _storage.write(key: AppConstants.lastSyncTimestamp, value: timestamp);
  }

  static Future<String?> get getLastSyncTimestamp async {
    return await _storage.read(key: AppConstants.lastSyncTimestamp);
  }

  static Future<void> saveThemeMode(String mode) async {
    await _storage.write(key: AppConstants.themeMode, value: mode);
  }

  static Future<String?> get getThemeMode async {
    return await _storage.read(key: AppConstants.themeMode);
  }
  /// 🔹 Clear all stored data (useful for logout)
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
