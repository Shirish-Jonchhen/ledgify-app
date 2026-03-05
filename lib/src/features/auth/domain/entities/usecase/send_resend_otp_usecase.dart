import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/features/auth/data/model/otp_response/otp_response.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/send_resend_otp_params.dart';

import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../repository/auth_repository.dart';

@lazySingleton
class SendOrResendOtpUseCase
    extends UseCase<ApiResponse<OtpResponse>, SendOrResendOtpParams> {
  final AuthRepository _authRepository;

  SendOrResendOtpUseCase(this._authRepository);

  @override
  Future<Either<AppError, ApiResponse<OtpResponse>>> call(
    SendOrResendOtpParams params,
  ) async {
    return await _authRepository.sendOrResendOtp(
      phoneNumber: params.phoneNumber,
      resendToken: params.resendToken,
    );
  }
}
