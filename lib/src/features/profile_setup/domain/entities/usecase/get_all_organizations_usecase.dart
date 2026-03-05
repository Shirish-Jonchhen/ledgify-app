import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart' show lazySingleton;
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';

import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../repository/profile_setup_repository.dart';

@lazySingleton
class GetAllOrganizationsUseCase
    extends UseCase<ApiResponse<List<Organization>>, NoParams> {
  final ProfileSetupRepository _repository;

  GetAllOrganizationsUseCase(this._repository);

  @override
  Future<Either<AppError, ApiResponse<List<Organization>>>> call(
    NoParams params,
  ) async {
    return await _repository.getAllOrganizations();
  }
}
