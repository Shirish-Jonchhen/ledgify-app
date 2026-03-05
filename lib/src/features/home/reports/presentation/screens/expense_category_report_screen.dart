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
class ExpenseCategoryReportPage extends StatefulWidget {
  const ExpenseCategoryReportPage({super.key});

  @override
  State<ExpenseCategoryReportPage> createState() =>
      _ExpenseCategoryReportPageState();
}

class _ExpenseCategoryReportPageState extends State<ExpenseCategoryReportPage> {
  bool _isLoading = true;

  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();
  String _selectedPeriod = 'thisMonth';

  List<_CategoryData> _categories = [];
  double _totalExpenses = 0;

  // Colors for categories
  static const List<Color> _categoryColors = [
    Color(0xFF2E63FF),
    Color(0xFFFF5F2D),
    Color(0xFF00D283),
    Color(0xFF8B5CF6),
    Color(0xFFF59E0B),
    Color(0xFFFF4D4D),
    Color(0xFF14B8A6),
    Color(0xFFEC4899),
    Color(0xFF64748B),
    Color(0xFF06B6D4),
  ];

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

    // Query expenses grouped by party name (acting as category)
    // In eBizTrack, expenses are typically recorded against parties like
    // "Rent", "Salary", "Transport", etc. which act as categories.
    final rows = await DatabaseHelper.rawQuery(
      '''
      SELECT 
        p.name AS category_name,
        COUNT(*) AS count,
        COALESCE(SUM(t.amount), 0) AS total_amount
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE p.organization_id = ?
        AND LOWER(REPLACE(t.transaction_type, '_', ' ')) IN ('expense', 'expenses')
        AND COALESCE(t.transaction_date, t.created_at) >= ?
        AND COALESCE(t.transaction_date, t.created_at) <= ?
      GROUP BY p.name
      ORDER BY total_amount DESC
    ''',
      [orgId, startStr, endStr],
    );

    double total = 0;
    final categories = <_CategoryData>[];

    for (int i = 0; i < rows.length; i++) {
      final row = rows[i];
      final amount = _dbl(row['total_amount']);
      total += amount;
      categories.add(
        _CategoryData(
          name: row['category_name']?.toString() ?? 'Unknown',
          amount: amount,
          count: (row['count'] as num?)?.toInt() ?? 0,
          color: _categoryColors[i % _categoryColors.length],
        ),
      );
    }

    // Calculate percentage for each category
    for (int i = 0; i < categories.length; i++) {
      categories[i] = _CategoryData(
        name: categories[i].name,
        amount: categories[i].amount,
        count: categories[i].count,
        color: categories[i].color,
        percentage: total > 0 ? (categories[i].amount / total * 100) : 0,
      );
    }

    if (!mounted) return;
    setState(() {
      _categories = categories;
      _totalExpenses = total;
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

    final data = _categories
        .map(
          (c) => <String>[
            c.name,
            c.count.toString(),
            '${c.percentage.toStringAsFixed(1)}%',
            CurrencyFormatter.format(c.amount),
          ],
        )
        .toList();

    tables.add(
      PdfTableData(
        headers: ['Category', 'Count', 'Percentage', 'Amount (Rs)'],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.expenseCategory,
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}\nTotal Expenses: ${CurrencyFormatter.format(_totalExpenses)}',
      tables: tables,
      usePrintPreview: true,
    );
  }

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
          AppLocalizations.of(context)!.expenseCategory,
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

                  // Total card
                  _buildTotalCard(context),
                  24.height,

                  // Visual bar chart
                  if (_categories.isNotEmpty) ...[
                    _buildBarChart(context),
                    24.height,
                  ],

                  // Category list
                  _buildSectionLabel(
                    context,
                    AppLocalizations.of(context)!.breakdown,
                  ),
                  12.height,
                  if (_categories.isEmpty)
                    _buildEmptyState(context)
                  else
                    ..._categories.map(
                      (cat) => _buildCategoryTile(context, cat),
                    ),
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

  Widget _buildTotalCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: 20.padAll,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF5F2D), Color(0xFFFF8A65)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5F2D).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.totalExpenses,
            style: AppStyles.text14PxMedium(
              context,
            ).copyWith(color: Colors.white.withOpacity(0.85)),
          ),
          8.height,
          Text(
            'Rs. ${CurrencyFormatter.format(_totalExpenses)}',
            style: AppStyles.text28PxBold(
              context,
            ).copyWith(color: Colors.white),
          ),
          8.height,
          Text(
            AppLocalizations.of(context)!.nCategories(_categories.length),
            style: AppStyles.text12PxRegular(
              context,
            ).copyWith(color: Colors.white.withOpacity(0.7)),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxAmount = _categories.isNotEmpty
        ? _categories.map((c) => c.amount).reduce((a, b) => a > b ? a : b)
        : 1.0;

    return Container(
      padding: 20.padAll,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.distribution,
            style: AppStyles.text14PxSemiBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          16.height,
          ..._categories.take(8).map((cat) {
            final ratio = maxAmount > 0 ? (cat.amount / maxAmount) : 0.0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          cat.name,
                          style: AppStyles.text12PxMedium(context).copyWith(
                            color: isDark
                                ? const Color(0xFFCDD5E0)
                                : AppColors.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${cat.percentage.toStringAsFixed(1)}%',
                        style: AppStyles.text12PxMedium(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  6.height,
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 8,
                      backgroundColor: isDark
                          ? const Color(0xFF293046)
                          : const Color(0xFFF1F3F7),
                      valueColor: AlwaysStoppedAnimation<Color>(cat.color),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(BuildContext context, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      label,
      style: AppStyles.text12PxSemiBold(context).copyWith(
        color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.receipt_long_rounded,
              color: isDark ? const Color(0xFF5E6B7A) : AppColors.textSecondary,
              size: 48,
            ),
            16.height,
            Text(
              AppLocalizations.of(context)!.noExpensesRecorded,
              style: AppStyles.text16PxMedium(context).copyWith(
                color: isDark
                    ? const Color(0xFF8C93A3)
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTile(BuildContext context, _CategoryData category) {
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
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: category.color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  style: AppStyles.text14PxMedium(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                2.height,
                Text(
                  '${AppLocalizations.of(context)!.nTransactions(category.count)} • ${category.percentage.toStringAsFixed(1)}%',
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
            'Rs. ${CurrencyFormatter.format(category.amount)}',
            style: AppStyles.text14PxSemiBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _CategoryData {
  final String name;
  final double amount;
  final int count;
  final Color color;
  final double percentage;

  const _CategoryData({
    required this.name,
    required this.amount,
    required this.count,
    required this.color,
    this.percentage = 0,
  });
}
