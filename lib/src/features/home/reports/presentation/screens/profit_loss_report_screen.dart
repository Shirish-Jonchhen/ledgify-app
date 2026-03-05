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
class ProfitLossReportPage extends StatefulWidget {
  const ProfitLossReportPage({super.key});

  @override
  State<ProfitLossReportPage> createState() => _ProfitLossReportPageState();
}

class _ProfitLossReportPageState extends State<ProfitLossReportPage> {
  bool _isLoading = true;

  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();
  String _selectedPeriod = 'thisMonth';

  // Revenue
  double _totalSales = 0;
  double _totalPurchaseReturn = 0;

  // Expenditure
  double _totalPurchases = 0;
  double _totalExpenses = 0;
  double _totalSalesReturn = 0;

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
        COALESCE(SUM(t.amount), 0) AS total_amount
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE p.organization_id = ?
        AND (p.is_system IS NULL OR p.is_system = 0)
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
        purchaseReturn = 0;

    for (final row in rows) {
      final type = (row['type_normalized']?.toString() ?? '').trim();
      final amount = _dbl(row['total_amount']);

      if (type == 'sale' || type == 'sales') {
        sales += amount;
      } else if (type == 'purchase') {
        purchases += amount;
      } else if (type == 'expense' || type == 'expenses') {
        expenses += amount;
      } else if (type == 'sales return') {
        salesReturn += amount;
      } else if (type == 'purchase return') {
        purchaseReturn += amount;
      }
    }

    if (!mounted) return;
    setState(() {
      _totalSales = sales;
      _totalPurchases = purchases;
      _totalExpenses = expenses;
      _totalSalesReturn = salesReturn;
      _totalPurchaseReturn = purchaseReturn;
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
        title: 'Incomes',
        headers: ['Description', 'Amount (Rs)'],
        data: [
          [l10n.sales, CurrencyFormatter.format(_totalSales)],
          [l10n.purchaseReturn, CurrencyFormatter.format(_totalPurchaseReturn)],
          ['Total Income', CurrencyFormatter.format(_grossIncome)],
        ],
      ),
    );

    tables.add(
      PdfTableData(
        title: 'Expenditures',
        headers: ['Description', 'Amount (Rs)'],
        data: [
          [l10n.purchases, CurrencyFormatter.format(_totalPurchases)],
          [l10n.expenses, CurrencyFormatter.format(_totalExpenses)],
          [l10n.salesReturn, CurrencyFormatter.format(_totalSalesReturn)],
          ['Total Expenditure', CurrencyFormatter.format(_grossExpenditure)],
        ],
      ),
    );

    tables.add(
      PdfTableData(
        title: 'Summary',
        headers: ['Description', 'Amount (Rs)'],
        data: [
          [
            _isProfit ? l10n.netProfit : l10n.netLoss,
            CurrencyFormatter.format(_netProfitLoss.abs()),
          ],
        ],
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.profitLoss,
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}',
      tables: tables,
      usePrintPreview: true,
    );
  }

  double get _grossIncome => _totalSales + _totalPurchaseReturn;
  double get _grossExpenditure =>
      _totalPurchases + _totalExpenses + _totalSalesReturn;
  double get _netProfitLoss => _grossIncome - _grossExpenditure;
  bool get _isProfit => _netProfitLoss >= 0;

  void _selectPeriod(String periodKey) {
    final now = DateTime.now();
    switch (periodKey) {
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
          AppLocalizations.of(context)!.profitLoss,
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
                  _buildPeriodSelector(context),
                  12.height,
                  _buildDateRangeDisplay(context),
                  20.height,

                  // Net P&L Hero Card
                  _buildNetPLCard(context),
                  28.height,

                  // Revenue Section
                  _buildSectionHeader(
                    context,
                    AppLocalizations.of(context)!.revenue,
                    const Color(0xFF00D283),
                    Icons.trending_up_rounded,
                  ),
                  16.height,
                  _buildLineItem(
                    context,
                    AppLocalizations.of(context)!.sales,
                    _totalSales,
                  ),
                  _buildLineItem(
                    context,
                    AppLocalizations.of(context)!.purchaseReturns,
                    _totalPurchaseReturn,
                  ),
                  _buildDivider(context),
                  _buildSubTotal(
                    context,
                    AppLocalizations.of(context)!.grossIncome,
                    _grossIncome,
                    const Color(0xFF00D283),
                  ),
                  28.height,

                  // Expenditure Section
                  _buildSectionHeader(
                    context,
                    AppLocalizations.of(context)!.expenditure,
                    const Color(0xFFFF4D4D),
                    Icons.trending_down_rounded,
                  ),
                  16.height,
                  _buildLineItem(
                    context,
                    AppLocalizations.of(context)!.purchases,
                    _totalPurchases,
                  ),
                  _buildLineItem(
                    context,
                    AppLocalizations.of(context)!.expenses,
                    _totalExpenses,
                  ),
                  _buildLineItem(
                    context,
                    AppLocalizations.of(context)!.salesReturns,
                    _totalSalesReturn,
                  ),
                  _buildDivider(context),
                  _buildSubTotal(
                    context,
                    AppLocalizations.of(context)!.totalExpenditure,
                    _grossExpenditure,
                    const Color(0xFFFF4D4D),
                  ),
                  28.height,

                  // Net P&L
                  _buildNetPLRow(context),
                  40.height,
                ],
              ),
            ),
    );
  }

  Widget _buildPeriodSelector(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final periodKeys = ['thisMonth', 'lastMonth', 'thisQuarter', 'thisYear'];
    final periodLabels = {
      'thisMonth': l10n.thisMonth,
      'lastMonth': l10n.lastMonth,
      'thisQuarter': l10n.thisQuarter,
      'thisYear': l10n.thisYear,
    };

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: periodKeys.length + 1,
        separatorBuilder: (_, __) => 8.width,
        itemBuilder: (context, index) {
          if (index == periodKeys.length) {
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

  Widget _buildNetPLCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: 24.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _isProfit
              ? [const Color(0xFF00D283), const Color(0xFF00A86B)]
              : [const Color(0xFFFF4D4D), const Color(0xFFCC3333)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color:
                (_isProfit ? const Color(0xFF00D283) : const Color(0xFFFF4D4D))
                    .withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            _isProfit ? Icons.trending_up_rounded : Icons.trending_down_rounded,
            color: Colors.white.withOpacity(0.8),
            size: 40,
          ),
          12.height,
          Text(
            _isProfit
                ? AppLocalizations.of(context)!.netProfit.toUpperCase()
                : AppLocalizations.of(context)!.netLoss.toUpperCase(),
            style: AppStyles.text12PxSemiBold(context).copyWith(
              color: Colors.white.withOpacity(0.8),
              letterSpacing: 2.0,
            ),
          ),
          8.height,
          Text(
            'Rs. ${CurrencyFormatter.format(_netProfitLoss.abs())}',
            style: AppStyles.text30PxBold(
              context,
            ).copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    Color color,
    IconData icon,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        10.width,
        Text(
          title,
          style: AppStyles.text16PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildLineItem(BuildContext context, String label, double amount) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark ? const Color(0xFFCDD5E0) : AppColors.textPrimary,
            ),
          ),
          Text(
            'Rs. ${CurrencyFormatter.format(amount)}',
            style: AppStyles.text14PxMedium(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Divider(
      color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
      height: 1,
    );
  }

  Widget _buildSubTotal(
    BuildContext context,
    String label,
    double amount,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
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

  Widget _buildNetPLRow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = _isProfit ? const Color(0xFF00D283) : const Color(0xFFFF4D4D);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                _isProfit
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                color: color,
                size: 20,
              ),
              8.width,
              Text(
                _isProfit
                    ? AppLocalizations.of(context)!.netProfit
                    : AppLocalizations.of(context)!.netLoss,
                style: AppStyles.text16PxSemiBold(
                  context,
                ).copyWith(color: color),
              ),
            ],
          ),
          Text(
            'Rs. ${CurrencyFormatter.format(_netProfitLoss.abs())}',
            style: AppStyles.text18PxBold(context).copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
