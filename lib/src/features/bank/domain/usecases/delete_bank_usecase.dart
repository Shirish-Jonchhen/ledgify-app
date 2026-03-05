import 'package:dartz/dartz.dart';
import 'package:ledgify/src/core/errors/app_error.dart';

import '../repositories/bank_repository.dart';

class DeleteBankUseCase {
  final BankRepository _repository;

  DeleteBankUseCase(this._repository);

  Future<Either<AppError, Unit>> call(String bankId) async {
    try {
      await _repository.deleteBank(bankId);
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
