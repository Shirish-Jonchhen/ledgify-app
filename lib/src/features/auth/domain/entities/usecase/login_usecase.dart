import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/auth/data/model/otp_response/otp_response.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/login_params.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/send_resend_otp_params.dart';

import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../repository/auth_repository.dart';

@lazySingleton
class LoginUseCase
    extends UseCase<ApiResponse<AuthResponse>, LoginParams> {
  final AuthRepository _authRepository;

  LoginUseCase(this._authRepository);

  @override
  Future<Either<AppError, ApiResponse<AuthResponse>>> call(
      LoginParams params,
      ) async {
    return await _authRepository.login(
      idToken: params.idToken,
      deviceInfo: params.deviceInfo,
    );
  }
}
