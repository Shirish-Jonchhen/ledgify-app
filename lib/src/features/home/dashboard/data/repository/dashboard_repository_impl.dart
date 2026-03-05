import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nepali_utils/nepali_utils.dart';

import '../../domain/entities/dashboard_data.dart';
import '../../domain/entities/monthly_cash_flow.dart';
import '../../domain/entities/recent_transaction.dart';
import '../../domain/repositories/dashboard_repository.dart';

const List<String> _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const List<String> _analyticsTitles = ['Sales', 'Purchase', 'Expenses'];
const Set<String> _creditTransactionTypes = {
  'sale',
  'receive in',
  'purchase return',
};
const Set<String> _debitTransactionTypes = {
  'purchase',
  'expense',
  'payout',
  'sales return',
};

@LazySingleton(as: DashboardRepository)
class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<Either<AppError, DashboardData>> fetchDashboardData() async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      final prefs = await SharedPreferences.getInstance();
      final isBs = (prefs.getString('selected_calendar') ?? 'ad') == 'bs';
      if (orgId == null) {
        return Right(_emptyDashboardData(isBs));
      }
      final wallets = await DatabaseHelper.query(
        'wallets',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      final banks = await DatabaseHelper.query(
        'banks',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      final parties = await DatabaseHelper.query(
        'parties',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      final partyIds = parties
          .map((row) => row['id']?.toString())
          .whereType<String>()
          .toList();

      final transactions = partyIds.isEmpty
          ? <Map<String, dynamic>>[]
          : await DatabaseHelper.query(
              'transactions',
              where:
                  'party_id IN (${List.filled(partyIds.length, '?').join(',')})',
              whereArgs: partyIds,
            );

      final double walletBalance = wallets.fold<double>(
        0,
        (sum, row) => sum + _parseAmount(row['balance']),
      );
      final double bankBalance = banks.fold<double>(
        0,
        (sum, row) => sum + _parseAmount(row['balance']),
      );

      final double totalBalance = walletBalance + bankBalance;
      final DateTime now = DateTime.now();

      // Exclude internal (Self party) transactions from cash flow & analytics
      final systemPartyIds = parties
          .where((p) => (p['is_system'] as num?) == 1)
          .map((p) => p['id']?.toString())
          .whereType<String>()
          .toSet();

      final businessTransactions = transactions
          .where((tx) => !systemPartyIds.contains(tx['party_id']?.toString()))
          .toList();

      final dashboardData = DashboardData(
        totalBalance: totalBalance,
        toReceive: _sumByParties(parties, _receivingAmount),
        toGive: _sumByParties(parties, _payingAmount),
        cashFlow: _buildMonthlyCashFlow(businessTransactions, isBs),
        analytics: _buildMonthlyAnalytics(businessTransactions, now, isBs),
        recentTransactions: _buildRecentTransactions(transactions),
        analyticsMonthName: isBs
            ? NepaliDateFormat('MMM').format(now.toNepaliDateTime())
            : _monthNames[now.month - 1],
        growthPercentage: _calculateBalanceGrowth(
          transactions,
          totalBalance,
          isBs,
        ),
      );

      return Right(dashboardData);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  double _sumByPredicate(
    List<Map<String, dynamic>> transactions,
    bool Function(String) predicate,
  ) {
    return transactions.fold<double>(0, (sum, tx) {
      final type = _normalizeType(tx['transaction_type']);
      if (predicate(type)) {
        return sum + _parseAmount(tx['amount']);
      }
      return sum;
    });
  }

  double _sumByParties(
    List<Map<String, dynamic>> parties,
    double Function(double) mapFn,
  ) {
    return parties.fold<double>(0, (sum, party) {
      final balance = _parseAmount(party['balance']);
      return sum + mapFn(balance);
    });
  }

  List<MonthlyCashFlow> _buildMonthlyCashFlow(
    List<Map<String, dynamic>> transactions,
    bool isBs,
  ) {
    final now = DateTime.now();
    final nowBs = now.toNepaliDateTime();
    return List.generate(12, (index) {
      String label;
      int targetYear;
      int targetMonth;

      if (isBs) {
        targetYear = nowBs.year;
        targetMonth = nowBs.month - 11 + index;
        if (targetMonth <= 0) {
          targetMonth += 12;
          targetYear -= 1;
        }
        final d = NepaliDateTime(targetYear, targetMonth);
        label = NepaliDateFormat('MMM').format(d);
      } else {
        final d = DateTime(now.year, now.month - 11 + index);
        targetYear = d.year;
        targetMonth = d.month;
        label = _monthNames[targetMonth - 1];
      }

      final monthlyTransactions = transactions.where((tx) {
        final rawDate = _parseTransactionDate(
          tx['transaction_date'] ?? tx['created_at'],
        );
        if (rawDate == null) return false;
        if (isBs) {
          final bDate = rawDate.toNepaliDateTime();
          return bDate.year == targetYear && bDate.month == targetMonth;
        } else {
          return rawDate.year == targetYear && rawDate.month == targetMonth;
        }
      });

      final creditSum = monthlyTransactions.fold<double>(0, (sum, tx) {
        final type = _normalizeType(tx['transaction_type']);
        if (_isCreditType(type)) {
          return sum + _parseAmount(tx['amount']);
        }
        return sum;
      });

      final debitSum = monthlyTransactions.fold<double>(0, (sum, tx) {
        final type = _normalizeType(tx['transaction_type']);
        if (_isDebitType(type)) {
          return sum + _parseAmount(tx['amount']);
        }
        return sum;
      });

      return MonthlyCashFlow(month: label, credit: creditSum, debit: debitSum);
    });
  }

  Map<String, double> _buildMonthlyAnalytics(
    List<Map<String, dynamic>> transactions,
    DateTime currentMonth,
    bool isBs,
  ) {
    final analytics = {for (var title in _analyticsTitles) title: 0.0};

    final currentBsMonth = currentMonth.toNepaliDateTime();

    for (final tx in transactions) {
      final rawDate = _parseTransactionDate(
        tx['transaction_date'] ?? tx['created_at'],
      );
      if (rawDate == null) continue;

      bool matches = false;
      if (isBs) {
        final bDate = rawDate.toNepaliDateTime();
        matches =
            bDate.year == currentBsMonth.year &&
            bDate.month == currentBsMonth.month;
      } else {
        matches =
            rawDate.year == currentMonth.year &&
            rawDate.month == currentMonth.month;
      }

      if (!matches) continue;

      final type = _normalizeType(tx['transaction_type']);
      final amount = _parseAmount(tx['amount']);

      if (type == 'sale') {
        analytics['Sales'] = analytics['Sales']! + amount;
      } else if (type == 'purchase') {
        analytics['Purchase'] = analytics['Purchase']! + amount;
      } else if (type == 'expense') {
        analytics['Expenses'] = analytics['Expenses']! + amount;
      }
    }

    return analytics;
  }

  List<RecentTransaction> _buildRecentTransactions(
    List<Map<String, dynamic>> transactions,
  ) {
    final enriched = transactions.map((tx) {
      final date = _parseTransactionDate(
        tx['transaction_date'] ?? tx['created_at'],
      );
      return {'data': tx, 'date': date};
    }).toList();

    enriched.sort((a, b) {
      final first = a['date'] as DateTime?;
      final second = b['date'] as DateTime?;

      if (first == null && second == null) return 0;
      if (first == null) return 1;
      if (second == null) return -1;
      return second.compareTo(first);
    });

    final List<RecentTransaction> recent = [];
    for (final entry in enriched) {
      if (recent.length >= 5) break;

      final data = entry['data'] as Map<String, dynamic>;
      final rawType = data['transaction_type']?.toString() ?? '';
      final normalizedType = _normalizeType(rawType);
      final displayType = _formatType(normalizedType, rawType);
      final amount = _resolveDisplayAmount(data, normalizedType);
      final totalAmount = _parseAmount(data['amount']);
      final isCredit = _isCreditType(normalizedType);
      final serviceCharge = _parseAmount(data['service_charge']);
      final notes = _resolveDisplayNote(data, normalizedType);
      final title = displayType.isNotEmpty ? displayType : 'Transaction';

      recent.add(
        RecentTransaction(
          type: displayType.isNotEmpty ? displayType : 'Transaction',
          title: title,
          amount: amount,
          totalAmount: totalAmount,
          serviceCharge: serviceCharge,
          isCredit: isCredit,
          occurredAt: entry['date'] as DateTime?,
        ),
      );
    }

    return recent;
  }

  DashboardData _emptyDashboardData(bool isBs) {
    final now = DateTime.now();
    return DashboardData(
      totalBalance: 0,
      toReceive: 0,
      toGive: 0,
      cashFlow: _buildMonthlyCashFlow(const [], isBs),
      analytics: {for (var title in _analyticsTitles) title: 0},
      recentTransactions: const [],
      analyticsMonthName: isBs
          ? NepaliDateFormat('MMM').format(now.toNepaliDateTime())
          : _monthNames[now.month - 1],
      growthPercentage: 0.0,
    );
  }

  double _calculateBalanceGrowth(
    List<Map<String, dynamic>> transactions,
    double currentBalance,
    bool isBs,
  ) {
    final now = DateTime.now();
    double netChange = 0;

    for (final tx in transactions) {
      final rawDate = _parseTransactionDate(
        tx['transaction_date'] ?? tx['created_at'],
      );
      if (rawDate == null) continue;

      bool matches = false;
      if (isBs) {
        final bDate = rawDate.toNepaliDateTime();
        final nowBs = now.toNepaliDateTime();
        matches = bDate.year == nowBs.year && bDate.month == nowBs.month;
      } else {
        matches = rawDate.year == now.year && rawDate.month == now.month;
      }

      if (!matches) continue;

      final type = _normalizeType(tx['transaction_type']);
      final tAmt = _parseAmount(tx['amount']);
      final pAmt = _parseAmount(tx['paid_amount']);
      final sChg = _parseAmount(tx['service_charge']);

      // Calculate net effect on Cash/Bank Balance
      double txEffect = 0;
      if (type == 'sale') {
        txEffect = (pAmt - sChg).clamp(0.0, double.infinity);
      } else if (type == 'purchase') {
        txEffect = -pAmt;
      } else if (type == 'receive in') {
        txEffect = (tAmt - sChg).clamp(0.0, double.infinity);
      } else if (type == 'payout') {
        txEffect = -tAmt;
      } else if (type == 'expense') {
        txEffect = -tAmt;
      } else if (type == 'sales return') {
        txEffect = -pAmt;
      } else if (type == 'purchase return') {
        txEffect = (pAmt - sChg).clamp(0.0, double.infinity);
      }

      netChange += txEffect;
    }

    final startingBalance = currentBalance - netChange;
    if (startingBalance <= 0) {
      return netChange > 0 ? 100.0 : 0.0;
    }

    return (netChange / startingBalance) * 100;
  }

  double _parseAmount(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    final parsed = double.tryParse(value.toString());
    return parsed ?? 0;
  }

  double _resolveDisplayAmount(
    Map<String, dynamic> data,
    String normalizedType,
  ) {
    if (normalizedType == 'sale' || normalizedType == 'purchase') {
      final paid = _parseAmount(data['paid_amount']);
      if (paid > 0) return paid;
    }
    return _parseAmount(data['amount']);
  }

  String? _resolveDisplayNote(
    Map<String, dynamic> data,
    String normalizedType,
  ) {
    final existing = data['notes']?.toString();
    if (existing != null && existing.trim().isNotEmpty) {
      return existing;
    }
    if (normalizedType == 'sale') {
      final total = _parseAmount(data['amount']);
      final paid = _parseAmount(data['paid_amount']);
      final double remaining = (total - paid).clamp(0, double.infinity);
      return 'Paid Rs ${_formatAmount(paid)} · Remaining Rs ${_formatAmount(remaining)}';
    }
    return null;
  }

  String _formatAmount(double value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
  }

  DateTime? _parseTransactionDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString());
  }

  String _normalizeType(dynamic value) {
    final type = (value ?? '').toString();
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
      default:
        return raw.isNotEmpty ? raw : 'Transaction';
    }
  }

  bool _isCreditType(String type) => _creditTransactionTypes.contains(type);

  bool _isDebitType(String type) => _debitTransactionTypes.contains(type);

  double _receivingAmount(double balance) => balance > 0 ? balance : 0;

  double _payingAmount(double balance) => balance < 0 ? balance.abs() : 0;
}
