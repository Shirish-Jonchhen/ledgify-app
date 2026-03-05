import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/features/profile_setup/domain/entities/params/profile_setup_params.dart';
import 'package:ledgify/src/features/profile_setup/domain/repository/profile_setup_repository.dart';

import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';

@lazySingleton
class ProfileSetupUseCase
    extends UseCase<ApiResponse<bool>, ProfileSetupParams> {
  final ProfileSetupRepository _repository;

  ProfileSetupUseCase(this._repository);

  @override
  Future<Either<AppError, ApiResponse<bool>>> call(
      ProfileSetupParams params,
      ) async {
    return await _repository.setUpProfile(
      name: params.name,
      companyName: params.companyName,
    );
  }
}
