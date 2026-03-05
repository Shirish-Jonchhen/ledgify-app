import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';

import '../entities/wallet_entity.dart';
import '../repositories/wallet_repository.dart';

@lazySingleton
class GetWalletsUseCase extends UseCase<List<WalletEntity>, NoParams> {
  final WalletRepository _repository;

  GetWalletsUseCase(this._repository);

  @override
  Future<Either<AppError, List<WalletEntity>>> call(NoParams params) async {
    try {
      final wallets = await _repository.getAllWallets();
      return Right(wallets);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
