import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/auth/data/model/otp_response/otp_response.dart';

import '../../../../core/api_response/api_response.dart';
import '../../../../core/errors/app_error.dart';

abstract class AuthRepository {
  Future<Either<AppError, ApiResponse<OtpResponse>>> sendOrResendOtp({
    required String phoneNumber,
    int? resendToken,
  });

  Future<Either<AppError, ApiResponse<supabase.AuthResponse>>> verifyOtp({
    required String verificationId,
    required String code,
  });

  Future<Either<AppError, ApiResponse<AuthResponse>>> login({
    required String idToken,
    required String deviceInfo,
  });

  Future<Either<AppError, ApiResponse<void>>> logout();

  Future<Either<AppError, ApiResponse<File>>> fetchDb({
    required void Function(double progress) onProgress,
  });
}
