import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/features/auth/data/model/otp_response/otp_response.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/send_resend_otp_params.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/verify_otp_params.dart';

import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../repository/auth_repository.dart';

@lazySingleton
class VerifyOtpUseCase
    extends UseCase<ApiResponse<supabase.AuthResponse>, VerifyOtpParams> {
  final AuthRepository _authRepository;

  VerifyOtpUseCase(this._authRepository);

  @override
  Future<Either<AppError, ApiResponse<supabase.AuthResponse>>> call(
    VerifyOtpParams params,
  ) async {
    return await _authRepository.verifyOtp(
      verificationId: params.verificationId,
      code: params.code,
    );
  }
}
