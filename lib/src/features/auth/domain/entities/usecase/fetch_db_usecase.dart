import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/auth/domain/entities/params/fetch_db_params.dart';

import '../../../../../core/api_response/api_response.dart';
import '../../../../../core/errors/app_error.dart';
import '../../repository/auth_repository.dart';

@lazySingleton
class FetchDbUseCase extends UseCase<ApiResponse<File>, FetchDbParams> {
  final AuthRepository _authRepository;

  FetchDbUseCase(this._authRepository);

  @override
  Future<Either<AppError, ApiResponse<File>>> call(FetchDbParams params) async {
    return await _authRepository.fetchDb(onProgress: params.onProgress);
  }
}
