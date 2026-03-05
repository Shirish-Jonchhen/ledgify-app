import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/transaction_line_item.dart';
import '../repositories/transaction_repository.dart';

@lazySingleton
class GetTransactionLineItemsUseCase
    extends UseCase<List<TransactionLineItem>, NoParams> {
  final TransactionRepository _repository;

  GetTransactionLineItemsUseCase(this._repository);

  @override
  Future<Either<AppError, List<TransactionLineItem>>> call(NoParams params) async {
    return _repository.fetchTransactionLineItems();
  }
}
