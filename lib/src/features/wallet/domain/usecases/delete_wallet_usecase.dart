import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';

import '../repositories/wallet_repository.dart';

@lazySingleton
class DeleteWalletUseCase {
  final WalletRepository _repository;

  DeleteWalletUseCase(this._repository);

  Future<Either<AppError, Unit>> call(String walletId) async {
    try {
      await _repository.deleteWallet(walletId);
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
