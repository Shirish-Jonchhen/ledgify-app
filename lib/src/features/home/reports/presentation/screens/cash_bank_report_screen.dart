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
import 'package:ledgify/src/app/presentation/widgets/app_bottom_sheet_dropdown.dart';

@RoutePage()
class CashBankBookReportPage extends StatefulWidget {
  const CashBankBookReportPage({super.key});

  @override
  State<CashBankBookReportPage> createState() => _CashBankBookReportPageState();
}

class _CashBankBookReportPageState extends State<CashBankBookReportPage> {
  bool _isLoading = false;
  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();

  String _selectedAccountType = 'Cash'; // 'Cash' or 'Bank'
  Map<String, dynamic>? _selectedAccount;
  List<Map<String, dynamic>> _accounts = [];
  List<_BookEntry> _entries = [];
  double _openingBalance = 0;
  double _closingBalance = 0;

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  Future<void> _loadAccounts() async {
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;

    if (_selectedAccountType == 'Bank') {
      final banks = await DatabaseHelper.query(
        'banks',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      setState(() {
        _accounts = banks;
        _selectedAccount = banks.isNotEmpty ? banks.first : null;
      });
    } else {
      final wallets = await DatabaseHelper.query(
        'wallets',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      setState(() {
        _accounts = wallets;
        _selectedAccount = wallets.isNotEmpty ? wallets.first : null;
      });
    }
    _loadData();
  }

  Future<void> _loadData() async {
    if (_selectedAccount == null) return;

    setState(() => _isLoading = true);
    final accountId = _selectedAccount!['id'].toString();
    final isBank = _selectedAccountType == 'Bank';

    final startStr = _startDate.toIso8601String();
    final endStr = DateTime(
      _endDate.year,
      _endDate.month,
      _endDate.day,
      23,
      59,
      59,
    ).toIso8601String();

    // 1. Calculate Opening Balance
    // Inflow: Sale, Receive In, Purchase Return
    // Outflow: Purchase, Payout, Sales Return, Expense

    String idField = isBank ? 'bank_id' : 'wallet_id';

    final prevRows = await DatabaseHelper.rawQuery(
      '''
      SELECT 
        SUM(CASE 
          WHEN LOWER(transaction_type) IN ('sale', 'receive in', 'purchase return') THEN (paid_amount - service_charge)
          WHEN LOWER(transaction_type) IN ('purchase', 'payout', 'sales return', 'expense') THEN -paid_amount
          ELSE 0 
        END) as diff
      FROM transactions 
      WHERE $idField = ? AND created_at < ?
    ''',
      [accountId, startStr],
    );

    double diff = _dbl(prevRows.first['diff']);
    _openingBalance = _dbl(_selectedAccount!['opening_balance']) + diff;

    // 2. Fetch Transactions
    final rows = await DatabaseHelper.rawQuery(
      '''
      SELECT t.*, p.name as party_name 
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE t.$idField = ? AND COALESCE(t.transaction_date, t.created_at) >= ? AND COALESCE(t.transaction_date, t.created_at) <= ?
      ORDER BY COALESCE(t.transaction_date, t.created_at) ASC
    ''',
      [accountId, startStr, endStr],
    );

    List<_BookEntry> entries = [];
    double runningBalance = _openingBalance;

    for (final row in rows) {
      final type = row['transaction_type'].toString().toLowerCase();
      final paidAmount = _dbl(row['paid_amount']);
      final serviceCharge = _dbl(row['service_charge']);

      bool isInflow;
      double netAmount;
      if (['sale', 'receive in', 'purchase return'].contains(type)) {
        isInflow = true;
        netAmount = (paidAmount - serviceCharge).clamp(0, double.infinity);
        runningBalance += netAmount;
      } else {
        isInflow = false;
        netAmount = paidAmount;
        runningBalance -= netAmount;
      }

      entries.add(
        _BookEntry(
          date: DateTime.parse(row['created_at']),
          partyName: row['party_name'] ?? 'N/A',
          type: row['transaction_type'],
          amount: netAmount,
          isInflow: isInflow,
          balance: runningBalance,
        ),
      );
    }

    setState(() {
      _entries = entries;
      _closingBalance = runningBalance;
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

    final data = _entries
        .map(
          (e) => [
            DateHelper.format(context, e.date),
            e.partyName,
            e.type,
            e.isInflow ? CurrencyFormatter.format(e.amount) : '',
            !e.isInflow ? CurrencyFormatter.format(e.amount) : '',
            CurrencyFormatter.format(e.balance),
          ],
        )
        .toList();

    tables.add(
      PdfTableData(
        headers: ['Date', 'Party', 'Type', 'Inflow', 'Outflow', 'Balance'],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: '${l10n.cashBankBook} - ${_selectedAccount?['name'] ?? ''}',
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}\nOpening Balance: ${CurrencyFormatter.format(_openingBalance)}\nClosing Balance: ${CurrencyFormatter.format(_closingBalance)}',
      tables: tables,
      usePrintPreview: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.cashBankBook,
          style: AppStyles.text18PxSemiBold(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.picture_as_pdf_rounded,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : AppColors.textPrimary,
            ),
            onPressed: () => _downloadPdf(context),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilters(context),
          if (_selectedAccount != null) _buildSummaryHeader(context),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _selectedAccount == null
                ? Center(
                    child: Text(AppLocalizations.of(context)!.noAccountsFound),
                  )
                : _entries.isEmpty
                ? Center(
                    child: Text(AppLocalizations.of(context)!.noRecordsFound),
                  )
                : _buildEntriesList(context),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: 16.padAll,
      color: isDark ? const Color(0xFF1A2139) : Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              _typeChip(context, 'Cash', AppLocalizations.of(context)!.cash),
              12.width,
              _typeChip(context, 'Bank', AppLocalizations.of(context)!.bank),
            ],
          ),
          12.height,
          if (_accounts.isNotEmpty)
            AppBottomSheetDropdown<Map<String, dynamic>>(
              label: AppLocalizations.of(context)!.selectAccount,
              selectedItemLabel: _selectedAccount?['name'],
              items: _accounts,
              itemLabelBuilder: (a) => a['name'] ?? 'Unknown',
              onItemSelected: (account) {
                setState(() => _selectedAccount = account);
                _loadData();
              },
            ),
          12.height,
          Row(
            children: [
              Expanded(
                child: _dateTile(
                  context,
                  AppLocalizations.of(context)!.from,
                  _startDate,
                  (d) => setState(() => _startDate = d),
                ),
              ),
              12.width,
              Expanded(
                child: _dateTile(
                  context,
                  AppLocalizations.of(context)!.to,
                  _endDate,
                  (d) => setState(() => _endDate = d),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _typeChip(BuildContext context, String type, String label) {
    bool isSelected = _selectedAccountType == type;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedAccountType = type);
        _loadAccounts();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: AppStyles.text12PxMedium(
            context,
          ).copyWith(color: isSelected ? Colors.white : Colors.grey),
        ),
      ),
    );
  }

  Widget _dateTile(
    BuildContext context,
    String label,
    DateTime date,
    Function(DateTime) onPicked,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () async {
        final d = await showAppDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
        );
        if (d != null) {
          onPicked(d);
          _loadData();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF293046) : const Color(0xFFF1F3F7),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppStyles.text10PxRegular(context)),
            Text(
              DateHelper.format(context, date),
              style: AppStyles.text12PxMedium(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.primaryColor.withOpacity(0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _summaryBox(
            context,
            AppLocalizations.of(context)!.opening,
            _openingBalance,
          ),
          _summaryBox(
            context,
            AppLocalizations.of(context)!.closing,
            _closingBalance,
          ),
        ],
      ),
    );
  }

  Widget _summaryBox(BuildContext context, String label, double amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.text10PxRegular(context)),
        Text(
          'Rs. ${CurrencyFormatter.format(amount)}',
          style: AppStyles.text14PxBold(context),
        ),
      ],
    );
  }

  Widget _buildEntriesList(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView.builder(
      itemCount: _entries.length,
      itemBuilder: (context, index) {
        final entry = _entries[index];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
              ),
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 70,
                child: Text(
                  DateHelper.format(context, entry.date),
                  style: AppStyles.text10PxMedium(context),
                ),
              ),
              12.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.partyName,
                      style: AppStyles.text12PxMedium(context),
                      maxLines: 1,
                    ),
                    Text(entry.type, style: AppStyles.text10PxRegular(context)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${entry.isInflow ? '+' : '-'}Rs. ${CurrencyFormatter.format(entry.amount)}',
                    style: AppStyles.text12PxSemiBold(context).copyWith(
                      color: entry.isInflow
                          ? const Color(0xFF00D283)
                          : const Color(0xFFFF4D4D),
                    ),
                  ),
                  Text(
                    '${AppLocalizations.of(context)!.bal}: Rs. ${CurrencyFormatter.format(entry.balance)}',
                    style: AppStyles.text10PxRegular(context),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BookEntry {
  final DateTime date;
  final String partyName;
  final String type;
  final double amount;
  final bool isInflow;
  final double balance;

  _BookEntry({
    required this.date,
    required this.partyName,
    required this.type,
    required this.amount,
    required this.isInflow,
    required this.balance,
  });
}
