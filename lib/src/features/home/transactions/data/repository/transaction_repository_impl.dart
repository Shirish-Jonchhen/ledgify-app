import 'dart:convert';
import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/databse_repositories/sync_logger.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/helper/database_helper.dart';
import '../../../../../core/helper/storage_helper.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_line_item.dart';
import '../../domain/repositories/transaction_repository.dart';

import 'package:uuid/uuid.dart';
import 'package:sqflite/sqflite.dart';
import '../../domain/entities/transaction_filter.dart';

const Set<String> _creditTypes = {
  'sale',
  'sales',
  'receive in',
  'purchase return',
  'transfer in',
};

@LazySingleton(as: TransactionRepository)
class TransactionRepositoryImpl implements TransactionRepository {
  @override
  Future<Either<AppError, List<TransactionEntity>>> fetchTransactions({
    TransactionFilter? filter,
  }) async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) {
        return const Right([]);
      }

      String whereClause = 'p.organization_id = ?';
      List<Object> whereArgs = [orgId];

      if (filter != null) {
        if (filter.partyId != null) {
          whereClause += ' AND t.party_id = ?';
          whereArgs.add(filter.partyId!);
        }
        if (filter.transactionTypes != null &&
            filter.transactionTypes!.isNotEmpty) {
          final placeholders = List.filled(
            filter.transactionTypes!.length,
            '?',
          ).join(',');
          whereClause += ' AND t.transaction_type IN ($placeholders)';
          whereArgs.addAll(filter.transactionTypes!);
        }
        final List<String> paymentMethodClauses = [];
        if (filter.paymentModes != null && filter.paymentModes!.isNotEmpty) {
          final placeholders = List.filled(
            filter.paymentModes!.length,
            '?',
          ).join(',');
          paymentMethodClauses.add('t.payment_mode IN ($placeholders)');
          whereArgs.addAll(filter.paymentModes!);
        }
        if (filter.bankIds != null && filter.bankIds!.isNotEmpty) {
          final placeholders = List.filled(
            filter.bankIds!.length,
            '?',
          ).join(',');
          paymentMethodClauses.add('t.bank_id IN ($placeholders)');
          whereArgs.addAll(filter.bankIds!);
        }
        if (filter.walletIds != null && filter.walletIds!.isNotEmpty) {
          final placeholders = List.filled(
            filter.walletIds!.length,
            '?',
          ).join(',');
          paymentMethodClauses.add('t.wallet_id IN ($placeholders)');
          whereArgs.addAll(filter.walletIds!);
        }

        if (paymentMethodClauses.isNotEmpty) {
          whereClause += ' AND (${paymentMethodClauses.join(' OR ')})';
        }
        if (filter.minAmount != null) {
          whereClause += ' AND t.amount >= ?';
          whereArgs.add(filter.minAmount!);
        }
        if (filter.maxAmount != null) {
          whereClause += ' AND t.amount <= ?';
          whereArgs.add(filter.maxAmount!);
        }
        if (filter.startDate != null) {
          whereClause += ' AND t.transaction_date >= ?';
          whereArgs.add(filter.startDate!.toIso8601String());
        }
        if (filter.endDate != null) {
          whereClause += ' AND t.transaction_date <= ?';
          whereArgs.add(filter.endDate!.toIso8601String());
        }
        if (filter.isFullyPaid != null) {
          if (filter.isFullyPaid!) {
            whereClause += ' AND t.amount <= t.paid_amount';
          } else {
            whereClause += ' AND t.amount > t.paid_amount';
          }
        }
      }

      final query =
          '''
        SELECT 
          t.*, 
          p.name as party_name,
          b.name as bank_name,
          b.short_name as bank_short_name,
          w.name as wallet_name,
          w.is_system as wallet_is_system,
          ec.name as category_name
        FROM transactions t
        JOIN parties p ON t.party_id = p.id
        LEFT JOIN banks b ON t.bank_id = b.id
        LEFT JOIN wallets w ON t.wallet_id = w.id
        LEFT JOIN expense_categories ec ON t.category_id = ec.id
        WHERE $whereClause
        ORDER BY COALESCE(t.transaction_date, t.created_at) DESC, t.id DESC
      ''';

      final transactions = await DatabaseHelper.rawQuery(query, whereArgs);

      final parsedTransactions = transactions.map((row) {
        final rawType = row['transaction_type']?.toString() ?? 'Unknown';
        final normalizedType = _normalizeType(rawType);
        final displayType = _formatType(normalizedType, rawType);
        final amount = _resolveDisplayAmount(row, normalizedType);
        final totalAmount = _parseAmount(row['amount']);
        final note = _resolveDisplayNote(row, normalizedType);
        final date = _parseDate(row['transaction_date']);
        final createdAt = _parseDate(row['created_at']);
        final paymentMode = row['payment_mode']?.toString() ?? '';

        String? paymentLabel;
        if (paymentMode.toLowerCase() == 'bank') {
          final sn = row['bank_short_name']?.toString();
          final fn = row['bank_name']?.toString();
          if (sn != null && sn.trim().isNotEmpty) {
            paymentLabel = sn;
          } else if (fn != null && fn.trim().isNotEmpty) {
            paymentLabel = fn;
          } else {
            paymentLabel = 'Bank';
          }
        } else if (paymentMode.toLowerCase() == 'wallet') {
          final isSystem = (row['wallet_is_system'] as num?) == 1;
          paymentLabel = isSystem
              ? 'Cash'
              : (row['wallet_name']?.toString() ?? 'Wallet');
        } else if (paymentMode.toLowerCase() == 'cash') {
          paymentLabel = 'Cash';
        } else if (paymentMode.toLowerCase() == 'cheque') {
          paymentLabel = 'Cheque';
        }

        return TransactionEntity(
          id: row['id']?.toString() ?? '',
          type: displayType,
          amount: amount,
          totalAmount: totalAmount,
          paymentMode: paymentMode,
          paymentMethodLabel: paymentLabel,
          notes: note,
          partyName: row['party_name']?.toString(),
          transactionDate: date,
          createdAt: createdAt,
          additionalCharge: _parseAmount(row['additional_charge']),
          serviceCharge: _parseAmount(row['service_charge']),
          discount: _parseAmount(row['discount']),
          vat: _parseAmount(row['vat']),
          paidAmount: _parseAmount(row['paid_amount']),
          isCredit: _creditTypes.contains(normalizedType),
          photo: _parsePhoto(row['photos']),
          categoryName: row['category_name']?.toString(),
        );
      }).toList();

      return Right(parsedTransactions);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  double _parseAmount(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }

  double _resolveDisplayAmount(
    Map<String, dynamic> row,
    String normalizedType,
  ) {
    if (normalizedType == 'sale' || normalizedType == 'purchase') {
      final paid = _parseAmount(row['paid_amount']);
      if (paid > 0) return paid;
    }
    return _parseAmount(row['amount']);
  }

  String _normalizeType(String type) {
    final cleaned = type
        .toLowerCase()
        .replaceAll('_', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned == 'sales') return 'sale';
    if (cleaned == 'expenses') return 'expense';
    return cleaned;
  }

  String _formatType(String normalized, String raw) {
    switch (normalized) {
      case 'sale':
        return 'Sale';
      case 'purchase':
        return 'Purchase';
      case 'sales return':
        return 'Sales Return';
      case 'purchase return':
        return 'Purchase Return';
      case 'expense':
        return 'Expense';
      case 'receive in':
        return 'Receive In';
      case 'payout':
        return 'Payout';
      case 'transfer in':
        return 'Transfer In';
      case 'transfer out':
        return 'Transfer Out';
      default:
        return raw.isNotEmpty ? raw : 'Transaction';
    }
  }

  String? _resolveDisplayNote(Map<String, dynamic> row, String normalizedType) {
    final existing = row['notes']?.toString();
    if (existing != null && existing.trim().isNotEmpty) {
      return existing;
    }
    return null;
  }

  DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString());
  }

  @override
  Future<Either<AppError, List<TransactionLineItem>>>
  fetchTransactionLineItems() async {
    try {
      final rows = await DatabaseHelper.rawQuery('''
        SELECT
          tli.*,
          p.name AS product_name,
          u.name AS unit_name
        FROM transaction_line_items tli
        LEFT JOIN products p ON p.id = tli.product_id
        LEFT JOIN units u ON u.id = tli.unit_id
        ORDER BY tli.created_at DESC
      ''');

      final items = rows.map((row) {
        final unitPrice = _parseAmount(row['unit_price']);
        final quantity = _parseAmount(row['quantity']);
        final totalPrice = _parseAmount(row['total_price']);
        final grossPrice = quantity * unitPrice;
        final lineDiscount = grossPrice - totalPrice;
        return TransactionLineItem(
          id: row['id']?.toString() ?? '',
          transactionId: row['transaction_id']?.toString() ?? '',
          productId: row['product_id']?.toString(),
          productName: row['product_name']?.toString(),
          unitId: row['unit_id']?.toString(),
          unitName: row['unit_name']?.toString(),
          quantity: quantity,
          unitPrice: unitPrice,
          factor: _parseAmount(row['factor']),
          totalPrice: totalPrice,
          discount: lineDiscount > 0 ? lineDiscount : null,
        );
      }).toList();

      return Right(items);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> deleteTransaction(String id) async {
    try {
      final initialTxQuery = await DatabaseHelper.query(
        'transactions',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (initialTxQuery.isEmpty) {
        return Left(AppError.serverError(message: 'Transaction not found'));
      }

      final firstTx = initialTxQuery.first;
      final String partyId = firstTx['party_id']?.toString() ?? '';
      final String createdAt = firstTx['created_at']?.toString() ?? '';

      // 1. Identify all transactions to be deleted (handles Internal Transfers)
      final List<Map<String, dynamic>> allTxsToDelete = [firstTx];

      // Check if it's an internal transfer (Self party)
      final selfPartyRows = await DatabaseHelper.query(
        'parties',
        where: 'id = ? AND is_system = 1',
        whereArgs: [partyId],
      );

      if (selfPartyRows.isNotEmpty) {
        final double baseAmount =
            _parseAmount(firstTx['amount']) -
            _parseAmount(firstTx['service_charge']);

        final baseTime = DateTime.tryParse(createdAt);
        if (baseTime != null) {
          final start = baseTime
              .subtract(const Duration(seconds: 2))
              .toIso8601String();
          final end = baseTime
              .add(const Duration(seconds: 2))
              .toIso8601String();

          // Find any other transaction for the "Self" party that matches the net amount
          final twinRows = await DatabaseHelper.query(
            'transactions',
            where:
                'party_id = ? AND ABS((amount - service_charge) - ?) < 0.01 AND id != ? AND (created_at BETWEEN ? AND ?)',
            whereArgs: [partyId, baseAmount, id, start, end],
          );

          if (twinRows.isNotEmpty) {
            allTxsToDelete.add(twinRows.first);
          }
        }
      }

      final String now = DateTime.now().toIso8601String();

      // 2. Pre-Delete Balance Guards for ALL targeted transactions
      for (final txRow in allTxsToDelete) {
        final String rawType = txRow['transaction_type']?.toString() ?? '';
        final String paymentMode = txRow['payment_mode']?.toString() ?? '';
        final String bId = txRow['bank_id']?.toString() ?? '';
        final String wId = txRow['wallet_id']?.toString() ?? '';
        final String normType = _normalizeType(rawType);
        final double totalAmt = _parseAmount(txRow['amount']);
        final double paidAmt = _parseAmount(txRow['paid_amount']);
        final double svcChg = _parseAmount(txRow['service_charge']);

        final bool isCredit =
            normType == 'sale' ||
            normType == 'receive in' ||
            normType == 'purchase return';

        if (isCredit && paymentMode.isNotEmpty) {
          double deduction = 0;
          if (normType == 'sale') {
            deduction = (paidAmt - svcChg).clamp(0.0, double.infinity);
          } else if (normType == 'receive in') {
            deduction = (totalAmt - svcChg).clamp(0.0, double.infinity);
          } else if (normType == 'purchase return') {
            deduction = (paidAmt - svcChg).clamp(0.0, double.infinity);
          }

          if (deduction > 0) {
            String? errorMsg;
            if (paymentMode.toLowerCase() == 'bank' && bId.isNotEmpty) {
              final bankRows = await DatabaseHelper.query(
                'banks',
                where: 'id = ?',
                whereArgs: [bId],
              );
              if (bankRows.isNotEmpty) {
                final curr = _parseAmount(bankRows.first['balance']);
                if (curr < deduction) {
                  errorMsg =
                      'Cannot delete: reversing this transfer would reduce "${bankRows.first['name']}" balance to Rs. ${(curr - deduction).toStringAsFixed(2)}.';
                }
              }
            } else if (paymentMode.toLowerCase() == 'wallet' &&
                wId.isNotEmpty) {
              final walletRows = await DatabaseHelper.query(
                'wallets',
                where: 'id = ?',
                whereArgs: [wId],
              );
              if (walletRows.isNotEmpty) {
                final curr = _parseAmount(walletRows.first['balance']);
                if (curr < deduction) {
                  errorMsg =
                      'Cannot delete: reversing this transfer would reduce "${walletRows.first['name']}" balance to Rs. ${(curr - deduction).toStringAsFixed(2)}.';
                }
              }
            } else if (paymentMode.toLowerCase() == 'cash') {
              final orgId = await StorageHelper.getCompanyId;
              if (orgId != null) {
                final cashRows = await DatabaseHelper.query(
                  'wallets',
                  where: 'organization_id = ? AND is_system = 1',
                  whereArgs: [orgId],
                );
                if (cashRows.isNotEmpty) {
                  final curr = _parseAmount(cashRows.first['balance']);
                  if (curr < deduction) {
                    errorMsg =
                        'Cannot delete: reversing this transfer would reduce Cash balance to Rs. ${(curr - deduction).toStringAsFixed(2)}.';
                  }
                }
              }
            }

            if (errorMsg != null) {
              return Left(AppError.serverError(message: errorMsg));
            }
          }
        }
      }
      // 3. Atomic Deletion of all targeted transactions
      await DatabaseHelper.runTransaction((txn) async {
        for (final txRow in allTxsToDelete) {
          final String txId = txRow['id'].toString();
          final String pId = txRow['party_id']?.toString() ?? '';
          final String rType = txRow['transaction_type']?.toString() ?? '';
          final String pMode = txRow['payment_mode']?.toString() ?? '';
          final String bId = txRow['bank_id']?.toString() ?? '';
          final String wId = txRow['wallet_id']?.toString() ?? '';
          final String nType = _normalizeType(rType);
          final double tAmt = _parseAmount(txRow['amount']);
          final double pAmt = _parseAmount(txRow['paid_amount']);
          final double sChg = _parseAmount(txRow['service_charge']);

          final double busTotal = tAmt - sChg;
          final double nPaid = (pAmt - sChg).clamp(0.0, double.infinity);

          double pRevAmt = 0;
          double bRevAmt = 0;

          if (nType == 'sale') {
            pRevAmt = (busTotal - nPaid).clamp(0.0, double.infinity);
            bRevAmt = nPaid;
          } else if (nType == 'purchase') {
            pRevAmt = (busTotal - nPaid).clamp(0.0, double.infinity);
            bRevAmt = pAmt;
          } else if (nType == 'receive in') {
            pRevAmt = tAmt;
            bRevAmt = busTotal;
          } else if (nType == 'payout') {
            pRevAmt = tAmt;
            bRevAmt = tAmt;
          } else if (nType == 'sales return') {
            pRevAmt = (busTotal - nPaid).clamp(0.0, double.infinity);
            bRevAmt = pAmt;
          } else if (nType == 'purchase return') {
            pRevAmt = (busTotal - nPaid).clamp(0.0, double.infinity);
            bRevAmt = nPaid;
          } else if (nType == 'expense') {
            bRevAmt = tAmt;
          }

          // 1. Reverse Party Balance
          if (pId.isNotEmpty && nType != 'expense') {
            final pRows = await txn.query(
              'parties',
              where: 'id = ?',
              whereArgs: [pId],
            );
            if (pRows.isNotEmpty) {
              double cur = _parseAmount(pRows.first['balance']);
              if (nType == 'sale' ||
                  nType == 'payout' ||
                  nType == 'purchase return') {
                cur -= pRevAmt;
              } else {
                cur += pRevAmt;
              }
              final update = {'balance': cur, 'updated_at': now};
              await txn.update(
                'parties',
                update,
                where: 'id = ?',
                whereArgs: [pId],
              );
              await SyncLogger.log(
                tableName: 'parties',
                operation: 'update',
                values: update,
                whereArgs: {'id': pId},
                txn: txn,
                triggerSync: false,
              );
            }
          }

          // 2. Reverse Stock & Products
          final stockRows = await txn.query(
            'stock_ledgers',
            where: 'transaction_id = ?',
            whereArgs: [txId],
          );
          for (final ledger in stockRows) {
            final String prodId = ledger['product_id']?.toString() ?? '';
            final double qDelta = _parseAmount(ledger['quantity']);
            if (prodId.isNotEmpty) {
              final prodQuery = await txn.query(
                'products',
                where: 'id = ?',
                whereArgs: [prodId],
              );
              if (prodQuery.isNotEmpty) {
                final double curStock = _parseAmount(prodQuery.first['stock']);
                final double newStock = curStock - qDelta;
                final update = {'stock': newStock, 'updated_at': now};
                await txn.update(
                  'products',
                  update,
                  where: 'id = ?',
                  whereArgs: [prodId],
                );
                await SyncLogger.log(
                  tableName: 'products',
                  operation: 'update',
                  values: update,
                  whereArgs: {'id': prodId},
                  txn: txn,
                  triggerSync: false,
                );
              }
            }
          }

          // 3. Reverse Bank/Wallet/Cash Balance
          if (pMode.isNotEmpty && bRevAmt > 0) {
            if (pMode.toLowerCase() == 'bank' && bId.isNotEmpty) {
              final bRows = await txn.query(
                'banks',
                where: 'id = ?',
                whereArgs: [bId],
              );
              if (bRows.isNotEmpty) {
                double cur = _parseAmount(bRows.first['balance']);
                if (nType == 'sale' ||
                    nType == 'receive in' ||
                    nType == 'purchase return') {
                  cur -= bRevAmt;
                } else {
                  cur += bRevAmt;
                }
                final update = {'balance': cur, 'updated_at': now};
                await txn.update(
                  'banks',
                  update,
                  where: 'id = ?',
                  whereArgs: [bId],
                );
                await SyncLogger.log(
                  tableName: 'banks',
                  operation: 'update',
                  values: update,
                  whereArgs: {'id': bId},
                  txn: txn,
                  triggerSync: false,
                );
              }
            } else if (pMode.toLowerCase() == 'wallet' && wId.isNotEmpty) {
              final wRows = await txn.query(
                'wallets',
                where: 'id = ?',
                whereArgs: [wId],
              );
              if (wRows.isNotEmpty) {
                double cur = _parseAmount(wRows.first['balance']);
                if (nType == 'sale' ||
                    nType == 'receive in' ||
                    nType == 'purchase return') {
                  cur -= bRevAmt;
                } else {
                  cur += bRevAmt;
                }
                final update = {'balance': cur, 'updated_at': now};
                await txn.update(
                  'wallets',
                  update,
                  where: 'id = ?',
                  whereArgs: [wId],
                );
                await SyncLogger.log(
                  tableName: 'wallets',
                  operation: 'update',
                  values: update,
                  whereArgs: {'id': wId},
                  txn: txn,
                  triggerSync: false,
                );
              }
            } else if (pMode.toLowerCase() == 'cash') {
              final orgId = await StorageHelper.getCompanyId;
              if (orgId != null) {
                final cRows = await txn.query(
                  'wallets',
                  where: 'organization_id = ? AND is_system = 1',
                  whereArgs: [orgId],
                );
                if (cRows.isNotEmpty) {
                  double cur = _parseAmount(cRows.first['balance']);
                  if (nType == 'sale' ||
                      nType == 'receive in' ||
                      nType == 'purchase return') {
                    cur -= bRevAmt;
                  } else {
                    cur += bRevAmt;
                  }
                  final update = {'balance': cur, 'updated_at': now};
                  await txn.update(
                    'wallets',
                    update,
                    where: 'id = ?',
                    whereArgs: [cRows.first['id']],
                  );
                  await SyncLogger.log(
                    tableName: 'wallets',
                    operation: 'update',
                    values: update,
                    whereArgs: {'id': cRows.first['id']},
                    txn: txn,
                    triggerSync: false,
                  );
                }
              }
            }
          }

          // 3.5 Revert Processed Cheques
          final chequeRows = await txn.query(
            'cheques',
            where: 'transaction_id = ?',
            whereArgs: [txId],
          );
          for (final cheque in chequeRows) {
            final status = cheque['status']?.toString().toLowerCase() ?? '';
            final amount = (cheque['amount'] as num?)?.toDouble() ?? 0.0;
            final isReceived =
                cheque['cheque_type']?.toString().toLowerCase() == 'received';

            if (status == 'deposited' || status == 'cleared') {
              if (isReceived) {
                // Was it deposited to a bank or cashed?
                final depBankId = cheque['deposited_bank_id']?.toString();
                if (depBankId != null && depBankId.isNotEmpty) {
                  final bRows = await txn.query(
                    'banks',
                    where: 'id = ?',
                    whereArgs: [depBankId],
                  );
                  if (bRows.isNotEmpty) {
                    final double current = _parseAmount(bRows.first['balance']);
                    final update = {
                      'balance': current - amount,
                      'updated_at': now,
                    };
                    await txn.update(
                      'banks',
                      update,
                      where: 'id = ?',
                      whereArgs: [depBankId],
                    );
                    await SyncLogger.log(
                      tableName: 'banks',
                      operation: 'update',
                      values: update,
                      whereArgs: {'id': depBankId},
                      txn: txn,
                      triggerSync: false,
                    );
                  }
                } else {
                  // Assume cashed if status is cleared but no bank id
                  final orgId = await StorageHelper.getCompanyId;
                  if (orgId != null) {
                    final cRows = await txn.query(
                      'wallets',
                      where: 'organization_id = ? AND is_system = 1',
                      whereArgs: [orgId],
                    );
                    if (cRows.isNotEmpty) {
                      final double current = _parseAmount(
                        cRows.first['balance'],
                      );
                      final update = {
                        'balance': current - amount,
                        'updated_at': now,
                      };
                      await txn.update(
                        'wallets',
                        update,
                        where: 'id = ?',
                        whereArgs: [cRows.first['id']],
                      );
                      await SyncLogger.log(
                        tableName: 'wallets',
                        operation: 'update',
                        values: update,
                        whereArgs: {'id': cRows.first['id']},
                        txn: txn,
                        triggerSync: false,
                      );
                    }
                  }
                }
              } else {
                // Issued cheque was cleared, reverse the deduction from issued bank
                final issBankId = cheque['issued_bank_id']?.toString();
                if (issBankId != null && issBankId.isNotEmpty) {
                  final bRows = await txn.query(
                    'banks',
                    where: 'id = ?',
                    whereArgs: [issBankId],
                  );
                  if (bRows.isNotEmpty) {
                    final double current = _parseAmount(bRows.first['balance']);
                    final update = {
                      'balance': current + amount,
                      'updated_at': now,
                    };
                    await txn.update(
                      'banks',
                      update,
                      where: 'id = ?',
                      whereArgs: [issBankId],
                    );
                    await SyncLogger.log(
                      tableName: 'banks',
                      operation: 'update',
                      values: update,
                      whereArgs: {'id': issBankId},
                      txn: txn,
                      triggerSync: false,
                    );
                  }
                }
              }
            }
          }

          // 4. Delete dependent records
          final deps = ['stock_ledgers', 'transaction_line_items', 'cheques'];
          for (final table in deps) {
            await txn.delete(
              table,
              where: 'transaction_id = ?',
              whereArgs: [txId],
            );
            await SyncLogger.log(
              tableName: table,
              operation: 'delete',
              whereArgs: {'transaction_id': txId},
              txn: txn,
              triggerSync: false,
            );
          }

          // 5. Delete the transaction itself
          await txn.delete('transactions', where: 'id = ?', whereArgs: [txId]);
          await SyncLogger.log(
            tableName: 'transactions',
            operation: 'delete',
            whereArgs: {'id': txId},
            txn: txn,
            triggerSync: false,
          );
        }
      });

      SyncLogger.triggerSync();
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> createInternalTransfer({
    required double amount,
    double serviceCharge = 0,
    required String fromAccountId,
    required String toAccountId,
    required String fromType,
    required String toType,
    String? remarks,
  }) async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) {
        return Left(AppError.serverError(message: 'Organization ID not found'));
      }

      await DatabaseHelper.runTransaction((txn) async {
        final baseTime = DateTime.now();
        final payoutTime = baseTime.toIso8601String();
        // Slightly offset the second transaction to ensure clear chronological sequence
        final receiveTime = baseTime
            .add(const Duration(milliseconds: 10))
            .toIso8601String();

        // 1. Find the "Self" party
        final partyRows = await txn.query(
          'parties',
          where: 'organization_id = ? AND is_system = 1',
          whereArgs: [orgId],
        );

        if (partyRows.isEmpty) {
          throw Exception('System "Self" party not found for organization');
        }

        final selfPartyId = partyRows.first['id'].toString();

        // 2. Create Payout Transaction (From Account)
        // Total deducted from source = amount + serviceCharge
        final double totalSourceDeduction = amount + serviceCharge;

        final outTxId = const Uuid().v4();
        final outTx = {
          'id': outTxId,
          'party_id': selfPartyId,
          'transaction_type': 'Payout',
          'amount': totalSourceDeduction,
          'paid_amount': totalSourceDeduction,
          'discount': 0,
          'vat': 0,
          'additional_charge': 0,
          'service_charge': serviceCharge,
          'payment_mode': fromType,
          'bank_id': fromType == 'bank' ? fromAccountId : null,
          'wallet_id': fromType == 'wallet' ? fromAccountId : null,
          'notes': remarks ?? 'Internal Transfer Out',
          'created_at': payoutTime,
          'updated_at': payoutTime,
        };

        await txn.insert('transactions', outTx);
        await SyncLogger.log(
          tableName: 'transactions',
          operation: 'insert',
          values: outTx,
          txn: txn,
          triggerSync: false,
        );

        // 3. Create Receive In Transaction (To Account)
        final inTxId = const Uuid().v4();
        final inTx = {
          'id': inTxId,
          'party_id': selfPartyId,
          'transaction_type': 'Receive In',
          'amount': amount,
          'paid_amount': amount,
          'discount': 0,
          'vat': 0,
          'additional_charge': 0,
          'service_charge': 0,
          'payment_mode': toType,
          'bank_id': toType == 'bank' ? toAccountId : null,
          'wallet_id': toType == 'wallet' ? toAccountId : null,
          'notes': remarks ?? 'Internal Transfer In',
          'created_at': receiveTime,
          'updated_at': receiveTime,
        };

        await txn.insert('transactions', inTx);
        await SyncLogger.log(
          tableName: 'transactions',
          operation: 'insert',
          values: inTx,
          txn: txn,
          triggerSync: false,
        );

        // 4. Update Source Account Balance (Subtract total amount including service charge)
        if (fromType == 'bank') {
          await _updateBankBalance(
            txn,
            fromAccountId,
            -totalSourceDeduction,
            payoutTime,
          );
        } else if (fromType == 'wallet') {
          await _updateWalletBalance(
            txn,
            fromAccountId,
            -totalSourceDeduction,
            payoutTime,
          );
        }

        // 5. Update Destination Account Balance (Add original amount)
        if (toType == 'bank') {
          await _updateBankBalance(txn, toAccountId, amount, receiveTime);
        } else if (toType == 'wallet') {
          await _updateWalletBalance(txn, toAccountId, amount, receiveTime);
        }
      });

      SyncLogger.triggerSync();
      return const Right(unit);
    } catch (e) {
      return Left(AppError.serverError(message: e.toString()));
    }
  }

  Future<void> _updateBankBalance(
    Transaction txn,
    String id,
    double delta,
    String now,
  ) async {
    final rows = await txn.query('banks', where: 'id = ?', whereArgs: [id]);
    if (rows.isNotEmpty) {
      final current = _parseAmount(rows.first['balance']);
      final update = {'balance': current + delta, 'updated_at': now};
      await txn.update('banks', update, where: 'id = ?', whereArgs: [id]);
      await SyncLogger.log(
        tableName: 'banks',
        operation: 'update',
        values: update,
        whereArgs: {'id': id},
        txn: txn,
        triggerSync: false,
      );
    }
  }

  Future<void> _updateWalletBalance(
    Transaction txn,
    String id,
    double delta,
    String now,
  ) async {
    final rows = await txn.query('wallets', where: 'id = ?', whereArgs: [id]);
    if (rows.isNotEmpty) {
      final current = _parseAmount(rows.first['balance']);
      final update = {'balance': current + delta, 'updated_at': now};
      await txn.update('wallets', update, where: 'id = ?', whereArgs: [id]);
      await SyncLogger.log(
        tableName: 'wallets',
        operation: 'update',
        values: update,
        whereArgs: {'id': id},
        txn: txn,
        triggerSync: false,
      );
    }
  }

  /// Safely parse photo field which might be Uint8List, List<int>, or base64 String
  Uint8List? _parsePhoto(dynamic value) {
    if (value == null) return null;
    if (value is Uint8List) return value;
    if (value is List) {
      return Uint8List.fromList(List<int>.from(value));
    }
    if (value is String && value.trim().isNotEmpty) {
      try {
        return base64Decode(value);
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}
