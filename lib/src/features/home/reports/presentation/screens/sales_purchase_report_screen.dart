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
class SalesPurchaseReportPage extends StatefulWidget {
  const SalesPurchaseReportPage({super.key});

  @override
  State<SalesPurchaseReportPage> createState() =>
      _SalesPurchaseReportPageState();
}

class _SalesPurchaseReportPageState extends State<SalesPurchaseReportPage>
    with SingleTickerProviderStateMixin {
  bool _isLoading = false;
  late TabController _tabController;
  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();

  List<Map<String, dynamic>> _salesEntries = [];
  List<Map<String, dynamic>> _purchaseEntries = [];
  double _totalSales = 0;
  double _totalPurchases = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;

    final startStr = _startDate.toIso8601String();
    final endStr = DateTime(
      _endDate.year,
      _endDate.month,
      _endDate.day,
      23,
      59,
      59,
    ).toIso8601String();

    final sales = await DatabaseHelper.rawQuery(
      '''
      SELECT t.*, p.name as party_name 
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE p.organization_id = ? AND LOWER(t.transaction_type) IN ('sale', 'sales') 
      AND COALESCE(t.transaction_date, t.created_at) >= ? AND COALESCE(t.transaction_date, t.created_at) <= ?
      ORDER BY COALESCE(t.transaction_date, t.created_at) DESC
    ''',
      [orgId, startStr, endStr],
    );

    final purchases = await DatabaseHelper.rawQuery(
      '''
      SELECT t.*, p.name as party_name 
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE p.organization_id = ? AND LOWER(t.transaction_type) = 'purchase'
      AND COALESCE(t.transaction_date, t.created_at) >= ? AND COALESCE(t.transaction_date, t.created_at) <= ?
      ORDER BY COALESCE(t.transaction_date, t.created_at) DESC
    ''',
      [orgId, startStr, endStr],
    );

    double sSum = 0;
    for (var r in sales) sSum += _dbl(r['amount']);

    double pSum = 0;
    for (var r in purchases) pSum += _dbl(r['amount']);

    setState(() {
      _salesEntries = sales;
      _purchaseEntries = purchases;
      _totalSales = sSum;
      _totalPurchases = pSum;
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

    if (_salesEntries.isNotEmpty) {
      tables.add(
        PdfTableData(
          title: '${l10n.sales} (${CurrencyFormatter.format(_totalSales)})',
          headers: ['Date', 'Time', 'Party Name', 'Amount'],
          data: _salesEntries
              .map(
                (e) => [
                  DateHelper.format(context, DateTime.parse(e['created_at'])),
                  DateHelper.format(
                    context,
                    DateTime.parse(e['created_at']),
                    adFormat: 'hh:mm a',
                    bsFormat: 'hh:mm a',
                  ),
                  e['party_name']?.toString() ?? '',
                  CurrencyFormatter.format(_dbl(e['amount'])),
                ],
              )
              .toList(),
        ),
      );
    }

    if (_purchaseEntries.isNotEmpty) {
      tables.add(
        PdfTableData(
          title:
              '${l10n.purchases} (${CurrencyFormatter.format(_totalPurchases)})',
          headers: ['Date', 'Time', 'Party Name', 'Amount'],
          data: _purchaseEntries
              .map(
                (e) => [
                  DateHelper.format(context, DateTime.parse(e['created_at'])),
                  DateHelper.format(
                    context,
                    DateTime.parse(e['created_at']),
                    adFormat: 'hh:mm a',
                    bsFormat: 'hh:mm a',
                  ),
                  e['party_name']?.toString() ?? '',
                  CurrencyFormatter.format(_dbl(e['amount'])),
                ],
              )
              .toList(),
        ),
      );
    }

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.salesPurchase,
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}',
      tables: tables,
      usePrintPreview: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.salesPurchase,
          style: AppStyles.text18PxSemiBold(context),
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
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primaryColor,
          labelColor: isDark ? Colors.white : AppColors.textPrimary,
          tabs: [
            Tab(text: AppLocalizations.of(context)!.sales),
            Tab(text: AppLocalizations.of(context)!.purchases),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildDateFilter(context),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _buildList(
                        context,
                        _salesEntries,
                        _totalSales,
                        const Color(0xFF00D283),
                      ),
                      _buildList(
                        context,
                        _purchaseEntries,
                        _totalPurchases,
                        const Color(0xFFFF5F2D),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateFilter(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: 16.padAll,
      color: isDark ? const Color(0xFF1A2139) : Colors.white,
      child: Row(
        children: [
          Expanded(
            child: _dateItem(
              context,
              AppLocalizations.of(context)!.from,
              _startDate,
              (d) => setState(() => _startDate = d),
            ),
          ),
          12.width,
          Expanded(
            child: _dateItem(
              context,
              AppLocalizations.of(context)!.to,
              _endDate,
              (d) => setState(() => _endDate = d),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateItem(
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

  Widget _buildList(
    BuildContext context,
    List<Map<String, dynamic>> entries,
    double total,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Container(
          padding: 16.padAll,
          width: double.infinity,
          color: color.withOpacity(0.05),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.totalCount(entries.length),
                style: AppStyles.text12PxMedium(context),
              ),
              Text(
                AppLocalizations.of(
                  context,
                )!.totalAmountLabel(CurrencyFormatter.format(total)),
                style: AppStyles.text14PxBold(context).copyWith(color: color),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: entries.length,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            itemBuilder: (context, index) {
              final e = entries[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: 12.padAll,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1A2139) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF293046)
                        : AppColors.borderLight,
                  ),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateHelper.format(
                            context,
                            DateTime.parse(e['created_at']),
                          ),
                          style: AppStyles.text12PxMedium(context),
                        ),
                        Text(
                          DateHelper.format(
                            context,
                            DateTime.parse(e['created_at']),
                            adFormat: 'hh:mm a',
                            bsFormat: 'hh:mm a',
                          ),
                          style: AppStyles.text10PxRegular(context),
                        ),
                      ],
                    ),
                    16.width,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e['party_name'] ?? '',
                            style: AppStyles.text14PxMedium(context),
                            maxLines: 1,
                          ),
                          Text(
                            '${AppLocalizations.of(context)!.mode}: ${e['payment_mode']}',
                            style: AppStyles.text10PxRegular(context),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'Rs. ${CurrencyFormatter.format(e['amount'])}',
                      style: AppStyles.text14PxSemiBold(context),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
