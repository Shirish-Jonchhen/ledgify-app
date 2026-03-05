import 'package:dartz/dartz.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';


import '../entities/bank_entity.dart';
import '../repositories/bank_repository.dart';

class GetBanksUseCase extends UseCase<List<BankEntity>, NoParams> {
  final BankRepository _repository;

  GetBanksUseCase(this._repository);

  @override
  Future<Either<AppError, List<BankEntity>>> call(NoParams params) async {
    try {
      final banks = await _repository.getAllBanks();
      return Right(banks);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
