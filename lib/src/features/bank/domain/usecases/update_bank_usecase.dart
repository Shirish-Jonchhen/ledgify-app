import 'package:dartz/dartz.dart';
import 'package:ledgify/src/core/errors/app_error.dart';

import '../entities/bank_entity.dart';
import '../repositories/bank_repository.dart';

class UpdateBankUseCase {
  final BankRepository _repository;

  UpdateBankUseCase(this._repository);

  Future<Either<AppError, Unit>> call(BankEntity bank) async {
    try {
      await _repository.updateBank(bank);
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
