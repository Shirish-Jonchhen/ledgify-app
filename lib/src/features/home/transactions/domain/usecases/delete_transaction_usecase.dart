import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/transaction_repository.dart';

@lazySingleton
class DeleteTransactionUseCase extends UseCase<Unit, String> {
  final TransactionRepository _repository;

  DeleteTransactionUseCase(this._repository);

  @override
  Future<Either<AppError, Unit>> call(String params) async {
    return _repository.deleteTransaction(params);
  }
}
