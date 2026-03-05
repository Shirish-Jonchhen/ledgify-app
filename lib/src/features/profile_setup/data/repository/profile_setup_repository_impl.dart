import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/api_response/api_response.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/features/profile_setup/data/source/profile_setup_remote_source.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../domain/repository/profile_setup_repository.dart';

@LazySingleton(as: ProfileSetupRepository)
class ProfileSetupRepositoryImpl implements ProfileSetupRepository {
  final ProfileSetupRemoteSource _remoteSource;

  ProfileSetupRepositoryImpl(this._remoteSource);

  @override
  Future<Either<AppError, ApiResponse<bool>>> setUpProfile({
    required String name,
    required String companyName,
  }) async {
    try {
      final response = await _remoteSource.setUpProfile(
        companyName: companyName,
        name: name,
      );
      return Right(response);
    } on AppException catch (e) {
      return Left(AppError.serverError(message: e.message));
    } catch (e) {
      return Left(
        AppError.serverError(message: "An unexpected error occurred"),
      );
    }
  }

  @override
  Future<Either<AppError, ApiResponse<List<Organization>>>>
  getAllOrganizations() async {
    try {
      final response = await _remoteSource.getAllOrganizations();
      return Right(response);
    } on AppException catch (e) {
      return Left(AppError.serverError(message: e.message));
    } catch (e) {
      return Left(
        AppError.serverError(message: "An unexpected error occurred"),
      );
    }
  }
}
