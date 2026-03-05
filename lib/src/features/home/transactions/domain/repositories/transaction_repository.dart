import 'package:dartz/dartz.dart';

import '../../../../../core/errors/app_error.dart';
import '../entities/transaction_entity.dart';
import '../entities/transaction_line_item.dart';
import '../entities/transaction_filter.dart';

abstract class TransactionRepository {
  Future<Either<AppError, List<TransactionEntity>>> fetchTransactions({
    TransactionFilter? filter,
  });
  Future<Either<AppError, List<TransactionLineItem>>>
  fetchTransactionLineItems();
  Future<Either<AppError, Unit>> deleteTransaction(String id);
  Future<Either<AppError, Unit>> createInternalTransfer({
    required double amount,
    double serviceCharge = 0,
    required String fromAccountId,
    required String toAccountId,
    required String fromType, // 'bank' or 'wallet'
    required String toType, // 'bank' or 'wallet'
    String? remarks,
  });
}
