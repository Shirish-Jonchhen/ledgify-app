import 'package:ledgify/src/core/helper/date_helper.dart';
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
class TaxReportPage extends StatefulWidget {
  const TaxReportPage({super.key});

  @override
  State<TaxReportPage> createState() => _TaxReportPageState();
}

class _TaxReportPageState extends State<TaxReportPage> {
  bool _isLoading = true;
  DateTime _startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _endDate = DateTime.now();

  double _taxCollected = 0; // From Sales
  double _taxPaid = 0; // From Purchases
  List<Map<String, dynamic>> _taxTransactions = [];

  @override
  void initState() {
    super.initState();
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

    final rows = await DatabaseHelper.rawQuery(
      '''
      SELECT t.*, p.name as party_name 
      FROM transactions t
      JOIN parties p ON t.party_id = p.id
      WHERE p.organization_id = ? AND (t.vat > 0 OR t.service_charge > 0)
      AND COALESCE(t.transaction_date, t.created_at) >= ? AND COALESCE(t.transaction_date, t.created_at) <= ?
      ORDER BY COALESCE(t.transaction_date, t.created_at) DESC
    ''',
      [orgId, startStr, endStr],
    );

    double collected = 0;
    double paid = 0;

    for (final r in rows) {
      final type = r['transaction_type'].toString().toLowerCase();
      final vat = _dbl(r['vat']);
      if (['sale', 'sales'].contains(type)) {
        collected += vat;
      } else if (type == 'purchase') {
        paid += vat;
      }
    }

    setState(() {
      _taxTransactions = rows;
      _taxCollected = collected;
      _taxPaid = paid;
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

    final data = _taxTransactions.map((tx) {
      final type = tx['transaction_type'].toString();
      return <String>[
        DateHelper.format(context, DateTime.parse(tx['created_at'])),
        tx['party_name'] ?? '',
        type,
        CurrencyFormatter.format(_dbl(tx['amount'])),
        CurrencyFormatter.format(_dbl(tx['vat'])),
      ];
    }).toList();

    tables.add(
      PdfTableData(
        headers: ['Date', 'Party Name', 'Type', 'Net Amount', 'VAT'],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.taxReport,
      subtitle:
          '${DateHelper.format(context, _startDate)} - ${DateHelper.format(context, _endDate)}\nTax Collected: ${CurrencyFormatter.format(_taxCollected)}\nTax Paid: ${CurrencyFormatter.format(_taxPaid)}\nLiability: ${CurrencyFormatter.format(_taxCollected - _taxPaid)}',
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
          AppLocalizations.of(context)!.taxReport,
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
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildSummary(context),
                Expanded(
                  child: ListView.builder(
                    itemCount: _taxTransactions.length,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    itemBuilder: (context, index) {
                      final tx = _taxTransactions[index];
                      final type = tx['transaction_type']
                          .toString()
                          .toLowerCase();
                      final isSale = ['sale', 'sales'].contains(type);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: 16.padAll,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1A2139)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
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
                                    DateTime.parse(tx['created_at']),
                                  ),
                                  style: AppStyles.text12PxMedium(context),
                                ),
                                Text(
                                  tx['transaction_type'],
                                  style: AppStyles.text10PxRegular(context),
                                ),
                              ],
                            ),
                            12.width,
                            Expanded(
                              child: Text(
                                tx['party_name'] ?? '',
                                style: AppStyles.text14PxMedium(context),
                                maxLines: 1,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Rs. ${CurrencyFormatter.format(tx['vat'])}',
                                  style: AppStyles.text14PxSemiBold(context)
                                      .copyWith(
                                        color: isSale
                                            ? const Color(0xFF00D283)
                                            : const Color(0xFFFF5F2D),
                                      ),
                                ),
                                Text(
                                  '${AppLocalizations.of(context)!.net}: Rs. ${CurrencyFormatter.format(tx['amount'])}',
                                  style: AppStyles.text10PxRegular(context),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSummary(BuildContext context) {
    return Container(
      padding: 20.padAll,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _summaryItem(
                context,
                AppLocalizations.of(context)!.taxCollected,
                _taxCollected,
              ),
              _summaryItem(
                context,
                AppLocalizations.of(context)!.taxPaid,
                _taxPaid,
              ),
            ],
          ),
          16.height,
          const Divider(color: Colors.white24),
          8.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.netPayable,
                style: AppStyles.text14PxMedium(
                  context,
                ).copyWith(color: Colors.white70),
              ),
              Text(
                'Rs. ${CurrencyFormatter.format((_taxCollected - _taxPaid).clamp(0, double.infinity))}',
                style: AppStyles.text18PxBold(
                  context,
                ).copyWith(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(BuildContext context, String label, double amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.text10PxRegular(
            context,
          ).copyWith(color: Colors.white70),
        ),
        Text(
          'Rs. ${CurrencyFormatter.format(amount)}',
          style: AppStyles.text16PxBold(context).copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
