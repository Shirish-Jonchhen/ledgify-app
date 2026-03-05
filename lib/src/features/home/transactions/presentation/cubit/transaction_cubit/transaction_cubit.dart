import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_line_item.dart';
import 'package:ledgify/src/features/home/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:ledgify/src/features/home/transactions/domain/usecases/get_transaction_line_items_usecase.dart';
import 'package:ledgify/src/features/home/transactions/domain/usecases/get_transactions_usecase.dart';

import 'transaction_state.dart';

import '../../../domain/entities/transaction_filter.dart';

@injectable
class TransactionCubit extends Cubit<TransactionState> {
  final GetTransactionsUseCase _useCase;
  final GetTransactionLineItemsUseCase _lineItemsUseCase;
  final DeleteTransactionUseCase _deleteTransactionUseCase;
  final Map<String, List<TransactionLineItem>> _lineItemsByTransaction = {};
  TransactionFilter _currentFilter = TransactionFilter.empty();

  TransactionCubit(
    this._useCase,
    this._lineItemsUseCase,
    this._deleteTransactionUseCase,
  ) : super(const TransactionState.initial());

  TransactionFilter get currentFilter => _currentFilter;

  Future<void> loadTransactions({
    TransactionFilter? filter,
    bool silent = false,
  }) async {
    _currentFilter = filter ?? _currentFilter;
    if (!silent) {
      emit(const TransactionState.loading());
    }
    final transactionResult = await _useCase(_currentFilter);
    await transactionResult.fold(
      (error) async {
        emit(TransactionState.failure(message: _mapError(error)));
      },
      (transactions) async {
        final lineItemsResult = await _lineItemsUseCase(const NoParams());
        lineItemsResult.fold(
          (lineError) =>
              emit(TransactionState.failure(message: _mapError(lineError))),
          (lineItems) {
            _setLineItems(lineItems);
            emit(TransactionState.success(transactions: transactions));
          },
        );
      },
    );
  }

  void clearFilter() {
    loadTransactions(filter: TransactionFilter.empty());
  }

  String _mapError(AppError error) => error.when(
    serverError: (message) => message,
    noInternet: () => 'No internet connection',
  );

  Future<Either<AppError, Unit>> deleteTransaction(String id) async {
    // Optimistically remove the transaction from the UI list immediately
    final currentState = state;
    if (currentState is TransactionStateSuccess) {
      final updated = currentState.transactions
          .where((tx) => tx.id != id)
          .toList();
      _lineItemsByTransaction.remove(id);
      emit(TransactionState.success(transactions: updated));
    }

    final result = await _deleteTransactionUseCase(id);
    result.fold(
      (error) => loadTransactions(silent: true),
      (_) => loadTransactions(silent: true),
    );
    return result;
  }

  List<TransactionLineItem> lineItemsFor(String transactionId) =>
      List.unmodifiable(_lineItemsByTransaction[transactionId] ?? []);

  void _setLineItems(List<TransactionLineItem> lineItems) {
    _lineItemsByTransaction
      ..clear()
      ..addAll(_groupLineItems(lineItems));
  }

  Map<String, List<TransactionLineItem>> _groupLineItems(
    List<TransactionLineItem> lineItems,
  ) {
    final Map<String, List<TransactionLineItem>> map = {};
    for (final item in lineItems) {
      map.putIfAbsent(item.transactionId, () => []).add(item);
    }
    return map;
  }
}
