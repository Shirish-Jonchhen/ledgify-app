import 'package:dartz/dartz.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';

import '../../../../core/api_response/api_response.dart';
import '../../../../core/errors/app_error.dart';

abstract class ProfileSetupRepository{
  Future<Either<AppError, ApiResponse<bool>>> setUpProfile({
    required String name,
    required String companyName,
  });
  Future<Either<AppError, ApiResponse<List<Organization>>>> getAllOrganizations();

}