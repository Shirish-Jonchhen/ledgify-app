import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/app/presentation/widgets/app_date_picker.dart';
import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';

@RoutePage()
class TransactionSummaryReportPage extends StatefulWidget {
  const TransactionSummaryReportPage({super.key});

  @override
  State<TransactionSummaryReportPage> createState() =>
      _TransactionSummaryReportPageState();
}

class _TransactionSummaryReportPageState
    extends State<TransactionSummaryReportPage> {
  bool _isLoading = true;

  // Date range
  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();
  String _selectedPeriod = 'thisMonth';

  // Data
  double _totalSales = 0;
  double _totalPurchases = 0;
  double _totalExpenses = 0;
  double _totalSalesReturn = 0;
  double _totalPurchaseReturn = 0;
  double _totalPaymentIn = 0;
  double _totalPaymentOut = 0;
  int _salesCount = 0;
  int _purchaseCount = 0;
  int _expenseCount = 0;
  int _salesReturnCount = 0;
  int _purchaseReturnCount = 0;
  int _paymentInCount = 0;
  int _paymentOutCount = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);

    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) {
      setState(() => _isLoading = false);
      return;
    }

    final startStr = _startDate.toIso8601String();
    final endStr = DateTime(
      _endDate.year,
      _endDate.month,
      _endDate.day,
      23,
      59,
      59,
    ).toIso8601String();

    final rows = await DatabaseHelper.rawQuery(
      '''
      SELECT 
        LOWER(REPLACE(t.transaction_type, '_', ' ')) AS type_normalized,
        COUNT(*) AS count,
        COALESCE(SUM(t.amount), 0) AS total_amount,
        COALESCE(SUM(t.paid_amount), 0) AS total_paid
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE p.organization_id = ?
        AND COALESCE(t.transaction_date, t.created_at) >= ?
        AND COALESCE(t.transaction_date, t.created_at) <= ?
      GROUP BY type_normalized
    ''',
      [orgId, startStr, endStr],
    );

    double sales = 0,
        purchases = 0,
        expenses = 0,
        salesReturn = 0,
        purchaseReturn = 0,
        paymentIn = 0,
        paymentOut = 0;
    int sCnt = 0,
        pCnt = 0,
        eCnt = 0,
        srCnt = 0,
        prCnt = 0,
        piCnt = 0,
        poCnt = 0;

    for (final row in rows) {
      final type = (row['type_normalized']?.toString() ?? '').trim();
      final amount = _dbl(row['total_amount']);
      final count = (row['count'] as num?)?.toInt() ?? 0;

      if (type == 'sale' || type == 'sales') {
        sales += amount;
        sCnt += count;
      } else if (type == 'purchase') {
        purchases += amount;
        pCnt += count;
      } else if (type == 'expense' || type == 'expenses') {
        expenses += amount;
        eCnt += count;
      } else if (type == 'sales return') {
        salesReturn += amount;
        srCnt += count;
      } else if (type == 'purchase return') {
        purchaseReturn += amount;
        prCnt += count;
      } else if (type == 'receive in') {
        paymentIn += amount;
        piCnt += count;
      } else if (type == 'payout') {
        paymentOut += amount;
        poCnt += count;
      }
    }

    if (!mounted) return;
    setState(() {
      _totalSales = sales;
      _totalPurchases = purchases;
      _totalExpenses = expenses;
      _totalSalesReturn = salesReturn;
      _totalPurchaseReturn = purchaseReturn;
      _totalPaymentIn = paymentIn;
      _totalPaymentOut = paymentOut;

      _salesCount = sCnt;
      _purchaseCount = pCnt;
      _expenseCount = eCnt;
      _salesReturnCount = srCnt;
      _purchaseReturnCount = prCnt;
      _paymentInCount = piCnt;
      _paymentOutCount = poCnt;
      _isLoading = false;
    });
  }

  double _dbl(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0;
  }

  Future<void> _downloadPdf(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final tables = <PdfTableData>[];

    tables.add(
      PdfTableData(
        headers: ['Transaction Type', 'Count', 'Amount (Rs)'],
        data: [
          [
            l10n.sales,
            _salesCount.toString(),
            CurrencyFormatter.format(_totalSales),
          ],
          [
            l10n.purchases,
            _purchaseCount.toString(),
            CurrencyFormatter.format(_totalPurchases),
          ],
          [
            l10n.expenses,
            _expenseCount.toString(),
            CurrencyFormatter.format(_totalExpenses),
          ],
          [
            l10n.salesReturn,
            _salesReturnCount.toString(),
            CurrencyFormatter.format(_totalSalesReturn),
          ],
          [
            l10n.purchaseReturn,
            _purchaseReturnCount.toString(),
            CurrencyFormatter.format(_totalPurchaseReturn),
          ],
          [
            l10n.receiveIn,
            _paymentInCount.toString(),
            CurrencyFormatter.format(_totalPaymentIn),
          ],
          [
            l10n.payout,
            _paymentOutCount.toString(),
            CurrencyFormatter.format(_totalPaymentOut),
          ],
        ],
      ),
    );

    tables.add(
      PdfTableData(
        title: 'Summary',
        headers: ['Description', 'Amount (Rs)'],
        data: [
          ['Total Inflow', CurrencyFormatter.format(_totalInflow)],
          ['Total Outflow', CurrencyFormatter.format(_totalOutflow)],
          ['Net Balance', CurrencyFormatter.format(_netBalance)],
        ],
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.transactionSummary,
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}',
      tables: tables,
      usePrintPreview: true,
    );
  }

  double get _totalInflow =>
      _totalSales + _totalPurchaseReturn + _totalPaymentIn;

  double get _totalOutflow =>
      _totalPurchases + _totalExpenses + _totalSalesReturn + _totalPaymentOut;

  double get _netBalance => _totalInflow - _totalOutflow;

  void _selectPeriod(String periodKey) {
    final now = DateTime.now();
    switch (periodKey) {
      case 'today':
        _startDate = DateTime(now.year, now.month, now.day);
        _endDate = now;
        break;
      case 'thisWeek':
        _startDate = now.subtract(Duration(days: now.weekday - 1));
        _startDate = DateTime(
          _startDate.year,
          _startDate.month,
          _startDate.day,
        );
        _endDate = now;
        break;
      case 'thisMonth':
        _startDate = DateTime(now.year, now.month, 1);
        _endDate = now;
        break;
      case 'lastMonth':
        final lastMonth = DateTime(now.year, now.month - 1, 1);
        _startDate = lastMonth;
        _endDate = DateTime(now.year, now.month, 0);
        break;
      case 'thisQuarter':
        final q = ((now.month - 1) ~/ 3) * 3 + 1;
        _startDate = DateTime(now.year, q, 1);
        _endDate = now;
        break;
      case 'thisYear':
        _startDate = DateTime(now.year, 1, 1);
        _endDate = now;
        break;
    }
    _selectedPeriod = periodKey;
    _loadData();
  }

  Future<void> _pickCustomDateRange() async {
    final picked = await showAppDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(
              context,
            ).colorScheme.copyWith(primary: AppColors.primaryColor),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      _startDate = picked.start;
      _endDate = picked.end;
      _selectedPeriod = 'custom';
      _loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppLocalizations.of(context)!.transactionSummary,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.picture_as_pdf_rounded,
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
            onPressed: () => _downloadPdf(context),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Period selector
                  _buildPeriodSelector(context),
                  12.height,
                  // Date range display
                  _buildDateRangeDisplay(context),
                  20.height,
                  // Net summary card
                  _buildNetSummaryCard(context),
                  24.height,
                  // Inflow section
                  _buildSectionLabel(
                    context,
                    AppLocalizations.of(context)!.moneyInCredits,
                    const Color(0xFF00D283),
                  ),
                  12.height,
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.sales,
                    amount: _totalSales,
                    count: _salesCount,
                    color: const Color(0xFF2E63FF),
                    icon: Icons.shopping_cart_rounded,
                  ),
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.purchaseReturns,
                    amount: _totalPurchaseReturn,
                    count: _purchaseReturnCount,
                    color: const Color(0xFF00D283),
                    icon: Icons.keyboard_return_rounded,
                  ),
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.paymentIn,
                    amount: _totalPaymentIn,
                    count: _paymentInCount,
                    color: const Color(0xFF8B5CF6),
                    icon: Icons.handshake_rounded,
                  ),
                  8.height,
                  _buildTotalRow(
                    context,
                    AppLocalizations.of(context)!.totalInflow,
                    _totalInflow,
                    const Color(0xFF00D283),
                  ),
                  24.height,
                  // Outflow section
                  _buildSectionLabel(
                    context,
                    AppLocalizations.of(context)!.moneyOutDebits,
                    const Color(0xFFFF4D4D),
                  ),
                  12.height,
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.purchases,
                    amount: _totalPurchases,
                    count: _purchaseCount,
                    color: const Color(0xFFFF5F2D),
                    icon: Icons.shopping_bag_rounded,
                  ),
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.expenses,
                    amount: _totalExpenses,
                    count: _expenseCount,
                    color: const Color(0xFFF59E0B),
                    icon: Icons.receipt_long_rounded,
                  ),
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.salesReturns,
                    amount: _totalSalesReturn,
                    count: _salesReturnCount,
                    color: const Color(0xFFFF4D4D),
                    icon: Icons.assignment_return_rounded,
                  ),
                  _buildTransactionRow(
                    context,
                    label: AppLocalizations.of(context)!.paymentOut,
                    amount: _totalPaymentOut,
                    count: _paymentOutCount,
                    color: const Color(0xFF64748B),
                    icon: Icons.money_off_csred_rounded,
                  ),
                  8.height,
                  _buildTotalRow(
                    context,
                    AppLocalizations.of(context)!.totalOutflow,
                    _totalOutflow,
                    const Color(0xFFFF4D4D),
                  ),
                  40.height,
                ],
              ),
            ),
    );
  }

  Widget _buildPeriodSelector(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final periodKeys = [
      'today',
      'thisWeek',
      'thisMonth',
      'lastMonth',
      'thisQuarter',
      'thisYear',
    ];
    final periodLabels = {
      'today': l10n.today,
      'thisWeek': l10n.thisWeek,
      'thisMonth': l10n.thisMonth,
      'lastMonth': l10n.lastMonth,
      'thisQuarter': l10n.thisQuarter,
      'thisYear': l10n.thisYear,
    };

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: periodKeys.length + 1, // +1 for custom
        separatorBuilder: (_, __) => 8.width,
        itemBuilder: (context, index) {
          if (index == periodKeys.length) {
            // Custom button
            final isSelected = _selectedPeriod == 'custom';
            return GestureDetector(
              onTap: _pickCustomDateRange,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryColor
                      : (isDark
                            ? const Color(0xFF1E2848)
                            : const Color(0xFFF1F3F7)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  l10n.custom,
                  style: AppStyles.text12PxMedium(context).copyWith(
                    color: isSelected
                        ? Colors.white
                        : (isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary),
                  ),
                ),
              ),
            );
          }

          final periodKey = periodKeys[index];
          final isSelected = _selectedPeriod == periodKey;
          return GestureDetector(
            onTap: () => _selectPeriod(periodKey),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryColor
                    : (isDark
                          ? const Color(0xFF1E2848)
                          : const Color(0xFFF1F3F7)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                periodLabels[periodKey] ?? periodKey,
                style: AppStyles.text12PxMedium(context).copyWith(
                  color: isSelected
                      ? Colors.white
                      : (isDark
                            ? const Color(0xFF8C93A3)
                            : AppColors.textSecondary),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDateRangeDisplay(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final startStr = DateHelper.format(context, _startDate);
    final endStr = DateHelper.format(context, _endDate);
    return Text(
      '$startStr — $endStr',
      style: AppStyles.text12PxRegular(context).copyWith(
        color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
      ),
    );
  }

  Widget _buildNetSummaryCard(BuildContext context) {
    final isPositive = _netBalance >= 0;

    return Container(
      width: double.infinity,
      padding: 20.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isPositive
              ? [const Color(0xFF00D283), const Color(0xFF00A86B)]
              : [const Color(0xFFFF4D4D), const Color(0xFFCC3333)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color:
                (isPositive ? const Color(0xFF00D283) : const Color(0xFFFF4D4D))
                    .withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isPositive
                ? AppLocalizations.of(context)!.netSurplus
                : AppLocalizations.of(context)!.netDeficit,
            style: AppStyles.text14PxMedium(
              context,
            ).copyWith(color: Colors.white.withOpacity(0.85)),
          ),
          8.height,
          Text(
            '${isPositive ? '+' : '-'} Rs. ${CurrencyFormatter.format(_netBalance.abs())}',
            style: AppStyles.text28PxBold(
              context,
            ).copyWith(color: Colors.white),
          ),
          16.height,
          Row(
            children: [
              _buildMiniStat(
                context,
                AppLocalizations.of(context)!.inflow,
                _totalInflow,
                Icons.arrow_downward_rounded,
              ),
              24.width,
              _buildMiniStat(
                context,
                AppLocalizations.of(context)!.outflow,
                _totalOutflow,
                Icons.arrow_upward_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(
    BuildContext context,
    String label,
    double amount,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(icon, color: Colors.white.withOpacity(0.7), size: 16),
        6.width,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppStyles.text10PxRegular(
                context,
              ).copyWith(color: Colors.white.withOpacity(0.7)),
            ),
            Text(
              'Rs. ${CurrencyFormatter.format(amount, abbreviateLargeNumbers: true)}',
              style: AppStyles.text12PxSemiBold(
                context,
              ).copyWith(color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionLabel(BuildContext context, String label, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        8.width,
        Text(
          label,
          style: AppStyles.text12PxSemiBold(context).copyWith(
            color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionRow(
    BuildContext context, {
    required String label,
    required double amount,
    required int count,
    required Color color,
    required IconData icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppStyles.text14PxMedium(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                2.height,
                Text(
                  AppLocalizations.of(context)!.nTransactions(count),
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? const Color(0xFF8C93A3)
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Rs. ${CurrencyFormatter.format(amount)}',
            style: AppStyles.text14PxSemiBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(
    BuildContext context,
    String label,
    double amount,
    Color color,
  ) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(dark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppStyles.text14PxSemiBold(context).copyWith(color: color),
          ),
          Text(
            'Rs. ${CurrencyFormatter.format(amount)}',
            style: AppStyles.text16PxBold(context).copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
