import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/src/app/presentation/widgets/app_date_picker.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';

@RoutePage()
class DayBookReportPage extends StatefulWidget {
  const DayBookReportPage({super.key});

  @override
  State<DayBookReportPage> createState() => _DayBookReportPageState();
}

class _DayBookReportPageState extends State<DayBookReportPage> {
  bool _isLoading = true;
  DateTime _selectedDate = DateTime.now();

  List<_DayBookEntry> _entries = [];
  double _totalCredit = 0;
  double _totalDebit = 0;

  static const Set<String> _creditTypes = {
    'sale',
    'sales',
    'receive in',
    'purchase return',
  };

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

    final startStr = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
    ).toIso8601String();
    final endStr = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      23,
      59,
      59,
    ).toIso8601String();

    final rows = await DatabaseHelper.rawQuery(
      '''
      SELECT 
        t.id,
        t.transaction_type,
        t.amount,
        t.paid_amount,
        t.payment_mode,
        t.created_at,
        t.notes,
        p.name AS party_name,
        b.name AS bank_name,
        b.short_name AS bank_short_name,
        w.name AS wallet_name,
        w.is_system AS wallet_is_system
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      LEFT JOIN banks b ON t.bank_id = b.id
      LEFT JOIN wallets w ON t.wallet_id = w.id
      WHERE p.organization_id = ?
        AND COALESCE(t.transaction_date, t.created_at) >= ?
        AND COALESCE(t.transaction_date, t.created_at) <= ?
      ORDER BY COALESCE(t.transaction_date, t.created_at) ASC
    ''',
      [orgId, startStr, endStr],
    );

    final entries = <_DayBookEntry>[];
    double totalCredit = 0;
    double totalDebit = 0;

    for (final row in rows) {
      final rawType = row['transaction_type']?.toString() ?? '';
      final normalizedType = rawType
          .toLowerCase()
          .replaceAll('_', ' ')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      final isCredit = _creditTypes.contains(normalizedType);
      final amount = _dbl(row['amount']);

      // Determine payment label
      final paymentMode = row['payment_mode']?.toString() ?? '';
      String paymentLabel = '';
      if (paymentMode.toLowerCase() == 'bank') {
        final sn = row['bank_short_name']?.toString();
        final fn = row['bank_name']?.toString();
        paymentLabel = (sn != null && sn.isNotEmpty) ? sn : (fn ?? 'Bank');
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

      // Format transaction type
      String displayType;
      switch (normalizedType) {
        case 'sale':
        case 'sales':
          displayType = 'Sale';
          break;
        case 'purchase':
          displayType = 'Purchase';
          break;
        case 'expense':
        case 'expenses':
          displayType = 'Expense';
          break;
        case 'sales return':
          displayType = 'Sales Return';
          break;
        case 'purchase return':
          displayType = 'Purchase Return';
          break;
        case 'receive in':
          displayType = 'Receive In';
          break;
        case 'payout':
          displayType = 'Payout';
          break;
        default:
          displayType = rawType;
      }

      final entry = _DayBookEntry(
        type: displayType,
        partyName: row['party_name']?.toString() ?? '',
        amount: amount,
        isCredit: isCredit,
        paymentLabel: paymentLabel,
        time: _parseTime(row['created_at']),
      );

      entries.add(entry);
      if (isCredit) {
        totalCredit += amount;
      } else {
        totalDebit += amount;
      }
    }

    if (!mounted) return;
    setState(() {
      _entries = entries;
      _totalCredit = totalCredit;
      _totalDebit = totalDebit;
      _isLoading = false;
    });
  }

  double _dbl(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0;
  }

  String _parseTime(dynamic value) {
    if (value == null) return '';
    final dt = DateTime.tryParse(value.toString());
    if (dt == null) return '';
    return DateHelper.format(
      context,
      dt,
      adFormat: 'hh:mm a',
      bsFormat: 'hh:mm a',
    );
  }

  Future<void> _downloadPdf(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final tables = <PdfTableData>[];

    final data = _entries
        .map(
          (e) => [
            e.time,
            e.partyName,
            e.type,
            e.isCredit ? CurrencyFormatter.format(e.amount) : '',
            !e.isCredit ? CurrencyFormatter.format(e.amount) : '',
            e.paymentLabel,
          ],
        )
        .toList();

    tables.add(
      PdfTableData(
        headers: ['Time', 'Party Name', 'Type', 'In (+)', 'Out (-)', 'Payment'],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.dayBook,
      subtitle:
          '${DateHelper.format(context, _selectedDate)}\nTotal In (+): ${CurrencyFormatter.format(_totalCredit)}\nTotal Out (-): ${CurrencyFormatter.format(_totalDebit)}',
      tables: tables,
      usePrintPreview: true,
    );
  }

  Future<void> _pickDate() async {
    final picked = await showAppDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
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
      _selectedDate = picked;
      _loadData();
    }
  }

  void _navigateDate(int days) {
    final newDate = _selectedDate.add(Duration(days: days));
    if (newDate.isAfter(DateTime.now())) return;
    _selectedDate = newDate;
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isToday = DateUtils.isSameDay(_selectedDate, DateTime.now());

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
          AppLocalizations.of(context)!.dayBook,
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
      body: Column(
        children: [
          // Date navigator
          _buildDateNavigator(context, isToday),
          12.height,
          // Summary
          _buildDaySummary(context),
          16.height,
          // Transaction list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _entries.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _entries.length,
                    itemBuilder: (context, index) {
                      return _buildEntryTile(context, _entries[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateNavigator(BuildContext context, bool isToday) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateStr = DateHelper.format(context, _selectedDate);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A2139) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(
                Icons.chevron_left_rounded,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              onPressed: () => _navigateDate(-1),
            ),
            GestureDetector(
              onTap: _pickDate,
              child: Column(
                children: [
                  Text(
                    isToday ? AppLocalizations.of(context)!.today : dateStr,
                    style: AppStyles.text14PxSemiBold(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  if (isToday)
                    Text(
                      dateStr,
                      style: AppStyles.text12PxRegular(context).copyWith(
                        color: isDark
                            ? const Color(0xFF8C93A3)
                            : AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.chevron_right_rounded,
                color: isToday
                    ? (isDark
                          ? Colors.white.withOpacity(0.3)
                          : AppColors.textPrimary.withOpacity(0.3))
                    : (isDark ? Colors.white : AppColors.textPrimary),
              ),
              onPressed: isToday ? null : () => _navigateDate(1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySummary(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: 12.padAll,
              decoration: BoxDecoration(
                color: const Color(
                  0xFF00D283,
                ).withOpacity(isDark ? 0.15 : 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.credit,
                    style: AppStyles.text12PxRegular(
                      context,
                    ).copyWith(color: const Color(0xFF00D283)),
                  ),
                  4.height,
                  Text(
                    'Rs. ${CurrencyFormatter.format(_totalCredit, abbreviateLargeNumbers: true)}',
                    style: AppStyles.text14PxBold(
                      context,
                    ).copyWith(color: const Color(0xFF00D283)),
                  ),
                ],
              ),
            ),
          ),
          12.width,
          Expanded(
            child: Container(
              padding: 12.padAll,
              decoration: BoxDecoration(
                color: const Color(
                  0xFFFF4D4D,
                ).withOpacity(isDark ? 0.15 : 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.debit,
                    style: AppStyles.text12PxRegular(
                      context,
                    ).copyWith(color: const Color(0xFFFF4D4D)),
                  ),
                  4.height,
                  Text(
                    'Rs. ${CurrencyFormatter.format(_totalDebit, abbreviateLargeNumbers: true)}',
                    style: AppStyles.text14PxBold(
                      context,
                    ).copyWith(color: const Color(0xFFFF4D4D)),
                  ),
                ],
              ),
            ),
          ),
          12.width,
          Expanded(
            child: Container(
              padding: 12.padAll,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(isDark ? 0.15 : 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.total,
                    style: AppStyles.text12PxRegular(
                      context,
                    ).copyWith(color: AppColors.primaryColor),
                  ),
                  4.height,
                  Text(
                    '${_entries.length}',
                    style: AppStyles.text14PxBold(
                      context,
                    ).copyWith(color: AppColors.primaryColor),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy_rounded,
            color: isDark ? const Color(0xFF5E6B7A) : AppColors.textSecondary,
            size: 48,
          ),
          16.height,
          Text(
            AppLocalizations.of(context)!.noTransactionsOnThisDay,
            style: AppStyles.text16PxMedium(context).copyWith(
              color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEntryTile(BuildContext context, _DayBookEntry entry) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = entry.isCredit
        ? const Color(0xFF00D283)
        : const Color(0xFFFF4D4D);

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
          // Time column
          SizedBox(
            width: 60,
            child: Text(
              entry.time,
              style: AppStyles.text10PxMedium(context).copyWith(
                color: isDark
                    ? const Color(0xFF8C93A3)
                    : AppColors.textSecondary,
              ),
            ),
          ),
          // Color indicator
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          12.width,
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        entry.type,
                        style: AppStyles.text10PxMedium(
                          context,
                        ).copyWith(color: color),
                      ),
                    ),
                    if (entry.paymentLabel.isNotEmpty) ...[
                      6.width,
                      Text(
                        '• ${entry.paymentLabel}',
                        style: AppStyles.text10PxRegular(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
                4.height,
                Text(
                  entry.partyName,
                  style: AppStyles.text14PxMedium(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          // Amount
          Text(
            '${entry.isCredit ? '+' : '-'} Rs. ${CurrencyFormatter.format(entry.amount)}',
            style: AppStyles.text14PxSemiBold(context).copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _DayBookEntry {
  final String type;
  final String partyName;
  final double amount;
  final bool isCredit;
  final String paymentLabel;
  final String time;

  const _DayBookEntry({
    required this.type,
    required this.partyName,
    required this.amount,
    required this.isCredit,
    required this.paymentLabel,
    required this.time,
  });
}
