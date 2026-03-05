import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';

import '../entities/wallet_entity.dart';
import '../repositories/wallet_repository.dart';

@lazySingleton
class AddWalletUseCase {
  final WalletRepository _repository;

  AddWalletUseCase(this._repository);

  Future<Either<AppError, Unit>> call(WalletEntity wallet) async {
    try {
      await _repository.addWallet(wallet);
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
