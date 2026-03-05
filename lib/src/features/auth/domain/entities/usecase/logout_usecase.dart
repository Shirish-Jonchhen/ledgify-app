import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../repository/auth_repository.dart';

@lazySingleton
class LogoutUseCase extends UseCase<ApiResponse<void>, NoParams> {
  final AuthRepository _authRepository;

  LogoutUseCase(this._authRepository);

  @override
  Future<Either<AppError, ApiResponse<void>>> call(NoParams params) async {
    return await _authRepository.logout();
  }
}
