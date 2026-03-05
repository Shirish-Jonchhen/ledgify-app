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
import 'package:ledgify/src/app/presentation/widgets/app_bottom_sheet_dropdown.dart';
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';

@RoutePage()
class PartyLedgerReportPage extends StatefulWidget {
  const PartyLedgerReportPage({super.key});

  @override
  State<PartyLedgerReportPage> createState() => _PartyLedgerReportPageState();
}

class _PartyLedgerReportPageState extends State<PartyLedgerReportPage> {
  bool _isLoading = false;
  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();

  Map<String, dynamic>? _selectedParty;
  List<Map<String, dynamic>> _parties = [];
  List<_LedgerEntry> _entries = [];
  double _openingBalance = 0;
  double _closingBalance = 0;

  @override
  void initState() {
    super.initState();
    _loadParties();
  }

  Future<void> _loadParties() async {
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;

    final parties = await DatabaseHelper.query(
      'parties',
      where: 'organization_id = ?',
      whereArgs: [orgId],
      orderBy: 'name ASC',
    );

    setState(() {
      _parties = parties;
    });
  }

  Future<void> _loadLedger() async {
    if (_selectedParty == null) return;

    setState(() => _isLoading = true);
    final partyId = _selectedParty!['id'].toString();

    // 1. Calculate Opening Balance (Party opening_balance + transactions BEFORE start date)
    // Positive = They owe us (Debit for us), Negative = We owe them (Credit for us)
    // But in Ledger:
    // Sale/ReceiveIn/PurchaseReturn = Money coming in / Party balance increases (Debit Party)
    // Purchase/PaymentOut/SalesReturn = Money going out / Party balance decreases (Credit Party)

    final startStr = _startDate.toIso8601String();
    final endStr = DateTime(
      _endDate.year,
      _endDate.month,
      _endDate.day,
      23,
      59,
      59,
    ).toIso8601String();

    // Sum of transactions before start date
    final prevTxRows = await DatabaseHelper.rawQuery(
      '''
      SELECT 
        SUM(CASE 
          WHEN LOWER(transaction_type) IN ('sale', 'receive in', 'purchase return') THEN (amount - service_charge)
          WHEN LOWER(transaction_type) IN ('purchase', 'payout', 'sales return') THEN -(amount - service_charge)
          ELSE 0 
        END) as balance_diff
      FROM transactions 
      WHERE party_id = ? AND created_at < ?
    ''',
      [partyId, startStr],
    );

    double diff = _dbl(prevTxRows.first['balance_diff']);
    double partyBaseOpening = _dbl(_selectedParty!['opening_balance']);
    _openingBalance = partyBaseOpening + diff;

    // 2. Fetch Transactions within range
    final txRows = await DatabaseHelper.rawQuery(
      '''
      SELECT * FROM transactions 
      WHERE party_id = ? AND COALESCE(transaction_date, created_at) >= ? AND COALESCE(transaction_date, created_at) <= ?
      ORDER BY COALESCE(transaction_date, created_at) ASC
    ''',
      [partyId, startStr, endStr],
    );

    List<_LedgerEntry> entries = [];
    double runningBalance = _openingBalance;

    for (final row in txRows) {
      final type = row['transaction_type'].toString().toLowerCase();
      final amount = _dbl(row['amount']);
      final serviceCharge = _dbl(row['service_charge']);
      final netAmount = amount - serviceCharge;

      bool isDebit; // Increasing what they owe us
      if (['sale', 'receive in', 'purchase return'].contains(type)) {
        isDebit = true;
        runningBalance += netAmount;
      } else {
        isDebit = false;
        runningBalance -= netAmount;
      }

      entries.add(
        _LedgerEntry(
          date: DateTime.parse(row['created_at']),
          type: row['transaction_type'],
          amount: netAmount,
          isDebit: isDebit,
          balance: runningBalance,
          notes: row['notes'] ?? '',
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
            e.type,
            e.notes,
            e.isDebit ? CurrencyFormatter.format(e.amount) : '',
            !e.isDebit ? CurrencyFormatter.format(e.amount) : '',
            '${CurrencyFormatter.format(e.balance.abs())} ${e.balance >= 0 ? "Dr" : "Cr"}',
          ],
        )
        .toList();

    tables.add(
      PdfTableData(
        headers: ['Date', 'Type', 'Notes', 'Debit', 'Credit', 'Balance'],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: '${l10n.partyLedger} - ${_selectedParty?['name'] ?? ''}',
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}\nOpening Balance: ${CurrencyFormatter.format(_openingBalance.abs())} ${_openingBalance >= 0 ? "Dr" : "Cr"}\nClosing Balance: ${CurrencyFormatter.format(_closingBalance.abs())} ${_closingBalance >= 0 ? "Dr" : "Cr"}',
      tables: tables,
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
          AppLocalizations.of(context)!.partyLedger,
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
          if (_selectedParty != null) _buildSummaryHeader(context),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _selectedParty == null
                ? _buildEmptyState(
                    context,
                    AppLocalizations.of(context)!.selectPartyToViewLedger,
                  )
                : _entries.isEmpty
                ? _buildEmptyState(
                    context,
                    AppLocalizations.of(context)!.noTransactionsFound,
                  )
                : _buildLedgerTable(context),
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
          AppBottomSheetDropdown<Map<String, dynamic>>(
            label: AppLocalizations.of(context)!.selectParty,
            selectedItemLabel: _selectedParty?['name'],
            items: _parties,
            itemLabelBuilder: (p) => p['name'] ?? 'Unknown',
            onItemSelected: (party) {
              setState(() => _selectedParty = party);
              _loadLedger();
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
                  () async {
                    final d = await showAppDatePicker(
                      context: context,
                      initialDate: _startDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now(),
                    );
                    if (d != null) {
                      setState(() => _startDate = d);
                      _loadLedger();
                    }
                  },
                ),
              ),
              12.width,
              Expanded(
                child: _dateTile(
                  context,
                  AppLocalizations.of(context)!.to,
                  _endDate,
                  () async {
                    final d = await showAppDatePicker(
                      context: context,
                      initialDate: _endDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now(),
                    );
                    if (d != null) {
                      setState(() => _endDate = d);
                      _loadLedger();
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dateTile(
    BuildContext context,
    String label,
    DateTime date,
    VoidCallback onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF293046) : const Color(0xFFF1F3F7),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today, size: 16, color: AppColors.primaryColor),
            8.width,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppStyles.text10PxRegular(context)),
                Text(
                  DateHelper.format(context, date),
                  style: AppStyles.text12PxMedium(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.05),
        border: Border(
          bottom: BorderSide(
            color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _summaryItem(
            context,
            AppLocalizations.of(context)!.opening,
            _openingBalance,
          ),
          _summaryItem(
            context,
            AppLocalizations.of(context)!.closing,
            _closingBalance,
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(
    BuildContext context,
    String label,
    double amount, {
    bool isBold = false,
  }) {
    final color = amount >= 0
        ? const Color(0xFF00D283)
        : const Color(0xFFFF4D4D);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.text10PxRegular(context)),
        Text(
          'Rs. ${CurrencyFormatter.format(amount.abs())} ${amount >= 0 ? 'Dr' : 'Cr'}',
          style: isBold
              ? AppStyles.text14PxBold(context).copyWith(color: color)
              : AppStyles.text14PxMedium(context).copyWith(color: color),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, String msg) {
    return Center(child: Text(msg, style: AppStyles.text14PxRegular(context)));
  }

  Widget _buildLedgerTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView.builder(
      itemCount: _entries.length,
      padding: const EdgeInsets.only(bottom: 20),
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
                width: 45,
                child: Column(
                  children: [
                    Text(
                      DateHelper.format(
                        context,
                        entry.date,
                        adFormat: 'dd',
                        bsFormat: 'dd',
                      ),
                      style: AppStyles.text14PxSemiBold(context),
                    ),
                    Text(
                      DateHelper.format(
                        context,
                        entry.date,
                        adFormat: 'MMM',
                        bsFormat: 'MMM',
                      ),
                      style: AppStyles.text10PxRegular(context),
                    ),
                  ],
                ),
              ),
              12.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(entry.type, style: AppStyles.text12PxMedium(context)),
                    if (entry.notes.isNotEmpty)
                      Text(
                        entry.notes,
                        style: AppStyles.text10PxRegular(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${entry.isDebit ? '' : '-'}Rs. ${CurrencyFormatter.format(entry.amount)}',
                    style: AppStyles.text12PxMedium(context).copyWith(
                      color: entry.isDebit
                          ? const Color(0xFF00D283)
                          : const Color(0xFFFF4D4D),
                    ),
                  ),
                  Text(
                    'Bal: ${CurrencyFormatter.format(entry.balance.abs())} ${entry.balance >= 0 ? 'Dr' : 'Cr'}',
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

class _LedgerEntry {
  final DateTime date;
  final String type;
  final double amount;
  final bool isDebit;
  final double balance;
  final String notes;

  _LedgerEntry({
    required this.date,
    required this.type,
    required this.amount,
    required this.isDebit,
    required this.balance,
    required this.notes,
  });
}
