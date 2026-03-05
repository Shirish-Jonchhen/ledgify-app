import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/api_response/api_response.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/auth/data/model/otp_response/otp_response.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repository/auth_repository.dart';
import '../source/auth_remote_source.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteSource _authRemoteSource;
  final NetworkInfo _networkInfo;

  const AuthRepositoryImpl(this._authRemoteSource, this._networkInfo);

  @override
  Future<Either<AppError, ApiResponse<OtpResponse>>> sendOrResendOtp({
    required String phoneNumber,
    int? resendToken,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _authRemoteSource.sendOrResendOtp(
          phoneNumber: phoneNumber,
          resendToken: resendToken,
        );
        return Right(response);
      } on AppException catch (e) {
        return Left(AppError.serverError(message: e.message));
      } catch (e) {
        return Left(
          AppError.serverError(message: "An unexpected error occurred"),
        );
      }
    } else {
      return Left(AppError.noInternet());
    }
  }

  @override
  Future<Either<AppError, ApiResponse<supabase.AuthResponse>>> verifyOtp({
    required String verificationId,
    required String code,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _authRemoteSource.verifyOtp(
          code: code,
          verificationId: verificationId,
        );
        return Right(response);
      } on AppException catch (e) {
        return Left(AppError.serverError(message: e.message));
      } catch (e) {
        return Left(
          AppError.serverError(message: "An unexpected error occurred"),
        );
      }
    } else {
      return Left(AppError.noInternet());
    }
  }

  @override
  Future<Either<AppError, ApiResponse<AuthResponse>>> login({
    required String idToken,
    required String deviceInfo,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _authRemoteSource.login(
          idToken: idToken,
          deviceInfo: deviceInfo,
        );
        return Right(response);
      } on AppException catch (e) {
        return Left(AppError.serverError(message: e.message));
      } catch (e, st) {
        print(e.toString());
        print(st.toString());
        return Left(
          AppError.serverError(message: "An unexpected error occurred"),
        );
      }
    } else {
      return Left(AppError.noInternet());
    }
  }

  @override
  Future<Either<AppError, ApiResponse<void>>> logout() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _authRemoteSource.logout();
        return Right(response);
      } on AppException catch (e) {
        return Left(AppError.serverError(message: e.message));
      } catch (e) {
        return Left(
          AppError.serverError(message: "An unexpected error occurred"),
        );
      }
    } else {
      return Left(AppError.noInternet());
    }
  }

  @override
  Future<Either<AppError, ApiResponse<File>>> fetchDb({
    required void Function(double progress) onProgress,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _authRemoteSource.fetchDb(
          onProgress: onProgress,
        );
        return Right(response);
      } on AppException catch (e) {
        return Left(AppError.serverError(message: e.message));
      } catch (e) {
        print(e.toString());
        return Left(
          AppError.serverError(message: "An unexpected error occurred"),
        );
      }
    } else {
      return Left(AppError.noInternet());
    }
  }
}
