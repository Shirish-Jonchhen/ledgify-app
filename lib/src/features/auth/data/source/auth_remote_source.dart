import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/api_response/api_response.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/auth/data/model/otp_response/otp_response.dart';
import 'package:logger/logger.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/errors/app_exceptions.dart';

abstract class AuthRemoteSource {
  Future<ApiResponse<OtpResponse>> sendOrResendOtp({
    required String phoneNumber,
    int? resendToken,
  });

  Future<ApiResponse<supabase.AuthResponse>> verifyOtp({
    required String verificationId,
    required String code,
  });

  Future<ApiResponse<AuthResponse>> login({
    required String idToken,
    required String deviceInfo,
  });

  Future<ApiResponse<void>> logout();

  Future<ApiResponse<File>> fetchDb({
    required void Function(double progress) onProgress,
  });
}

@LazySingleton(as: AuthRemoteSource)
class AuthRemoteSourceImpl implements AuthRemoteSource {
  final supabase.SupabaseClient _supabase;
  final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
  final Logger _logger;
  final Dio _dio;
  final Dio _authDio;

  AuthRemoteSourceImpl(
    @Named('un-authenticated') Dio dio,
    @Named('authenticated') Dio authDio,
    this._logger,
    this._supabase,
  ) : _dio = dio,
      _authDio = authDio;

  @override
  Future<ApiResponse<OtpResponse>> sendOrResendOtp({
    required String phoneNumber,
    int? resendToken,
  }) async {
    _logger.i("Sending Supabase OTP to: $phoneNumber");

    try {
      await _supabase.auth.signInWithOtp(phone: phoneNumber);

      return ApiResponse(
        data: OtpResponse(
          verificationId:
              phoneNumber, // Repurposing verificationId as phoneNumber
          resendToken: 0,
        ),
        message: "OTP sent successfully",
      );
    } catch (e, s) {
      _logger.e("Error sending OTP", error: e, stackTrace: s);
      throw AppException(message: e.toString());
    }
  }

  @override
  Future<ApiResponse<supabase.AuthResponse>> verifyOtp({
    required String verificationId,
    required String code,
  }) async {
    try {
      _logger.i("Verifying Supabase OTP for phone: $verificationId");

      final response = await _supabase.auth.verifyOTP(
        phone: verificationId,
        token: code,
        type: supabase.OtpType.sms,
      );

      if (response.session == null) {
        throw const AppException(
          message: "Verification failed: No session returned",
        );
      }

      return ApiResponse(data: response, message: "OTP verified successfully");
    } on supabase.AuthException catch (e) {
      _logger.e("OTP verification failed: ${e.message}");
      throw AppException(message: e.message);
    } catch (e, s) {
      _logger.e("Error verifying OTP", error: e, stackTrace: s);
      throw AppException(message: "Failed to verify OTP");
    }
  }

  @override
  Future<ApiResponse<AuthResponse>> login({
    required String idToken,
    required String deviceInfo,
  }) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {'id_token': idToken, 'device_info': deviceInfo},
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> userData = response.data.runtimeType == String
            ? jsonDecode(response.data)
            : response.data;

        StorageHelper.setSession(token: userData['token']);

        print(userData['token']);

        return ApiResponse(
          data: AuthResponse.fromJson(userData),
          message: userData["message"] ?? "User Logged In Successfully",
        );
      } else {
        throw const AppException(message: 'Unknown Error');
      }
    } on DioException catch (e) {
      Map<String, dynamic> error;
      if (e.response?.data is String) {
        error = jsonDecode(e.response?.data);
      } else {
        error = e.response?.data;
      }
      throw AppException(message: error['message'] ?? 'Unknown Error');
    }
  }

  @override
  Future<ApiResponse<void>> logout() async {
    try {
      final response = await _authDio.post('/logout');

      // Also sign out from Supabase client locally
      await _supabase.auth.signOut();

      if (response.statusCode == 200) {
        return ApiResponse(data: null, message: "Logged out successfully");
      } else {
        throw const AppException(message: 'Logout failed');
      }
    } on DioException catch (e) {
      Map<String, dynamic>? error;
      if (e.response?.data != null) {
        if (e.response?.data is String) {
          error = jsonDecode(e.response?.data);
        } else {
          error = e.response?.data;
        }
      }
      throw AppException(message: error?['message'] ?? 'Logout failed');
    }
  }

  @override
  Future<ApiResponse<File>> fetchDb({
    required void Function(double progress) onProgress,
  }) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      await Directory(dir.path).create(recursive: true);
      final dbPath = join(dir.path, 'exported.db');
      final file = File(dbPath);

      double simulatedProgress = 0;
      const tick = Duration(milliseconds: 150);
      bool downloadCompleted = false;

      // Start a timer to simulate smooth progress while downloading
      final timer = Timer.periodic(tick, (t) {
        if (!downloadCompleted && simulatedProgress < 95) {
          simulatedProgress += 2.5; // smooth progression
          onProgress(simulatedProgress.clamp(0, 95));
        }
      });

      while (simulatedProgress < 54) {
        simulatedProgress += 1.5;
        onProgress(simulatedProgress.clamp(0, 100));
        await Future.delayed(const Duration(milliseconds: 30));
      }

      // Actual network request happens here
      final response = await _authDio.get(
        '/export-sqlite',
        options: Options(responseType: ResponseType.bytes),
      );

      downloadCompleted = true;
      timer.cancel();

      if (response.statusCode == 200) {
        // Write the file locally
        await file.writeAsBytes(response.data);

        // Smoothly animate progress from current -> 100%
        while (simulatedProgress < 100) {
          simulatedProgress += 1.5;
          onProgress(simulatedProgress.clamp(0, 92));
          await Future.delayed(const Duration(milliseconds: 30));
        }

        return ApiResponse<File>(
          data: file,
          message: "Database downloaded successfully",
        );
      } else {
        throw const AppException(message: 'Unknown error occurred');
      }
    } on DioException catch (e, s) {
      _logger.e("DB download failed", error: e, stackTrace: s);
      throw AppException(message: e.message ?? 'Failed to fetch database');
    }
  }
}
