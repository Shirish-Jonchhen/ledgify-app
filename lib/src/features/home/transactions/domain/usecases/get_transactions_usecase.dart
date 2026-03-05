import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

import '../entities/transaction_filter.dart';

@lazySingleton
class GetTransactionsUseCase
    extends UseCase<List<TransactionEntity>, TransactionFilter?> {
  final TransactionRepository _repository;

  GetTransactionsUseCase(this._repository);

  @override
  Future<Either<AppError, List<TransactionEntity>>> call(
    TransactionFilter? params,
  ) async {
    return _repository.fetchTransactions(filter: params);
  }
}
