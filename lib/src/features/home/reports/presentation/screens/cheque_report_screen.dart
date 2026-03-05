import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';

@RoutePage()
class ChequeReportPage extends StatefulWidget {
  const ChequeReportPage({super.key});

  @override
  State<ChequeReportPage> createState() => _ChequeReportPageState();
}

class _ChequeReportPageState extends State<ChequeReportPage> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _cheques = [];
  int _pendingCount = 0;
  double _pendingValue = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;

    final rows = await DatabaseHelper.rawQuery(
      '''
      SELECT c.*, p.name as party_name, b1.name as issued_bank, b2.name as deposited_bank
      FROM cheques c
      JOIN transactions t ON c.transaction_id = t.id
      JOIN parties p ON t.party_id = p.id
      LEFT JOIN banks b1 ON c.issued_bank_id = b1.id
      LEFT JOIN banks b2 ON c.deposited_bank_id = b2.id
      WHERE p.organization_id = ?
      ORDER BY c.due_date ASC
    ''',
      [orgId],
    );

    int pending = 0;
    double pVal = 0;
    for (final r in rows) {
      if (r['status']?.toString().toLowerCase() == 'pending') {
        pending++;
        pVal += _dbl(r['amount']);
      }
    }

    setState(() {
      _cheques = rows;
      _pendingCount = pending;
      _pendingValue = pVal;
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

    final data = _cheques.map((c) {
      final status = c['status']?.toString() ?? 'Unknown';
      final isIssued = c['cheque_type']?.toString().toLowerCase() == 'issued';
      return <String>[
        c['party_name'] ?? 'N/A',
        c['cheque_number']?.toString() ?? 'N/A',
        DateHelper.format(context, DateTime.parse(c['due_date'])),
        isIssued ? l10n.out : l10n.in_,
        CurrencyFormatter.format(c['amount']),
        status,
      ];
    }).toList();

    tables.add(
      PdfTableData(
        headers: [
          'Party Name',
          'Cheque No.',
          'Due Date',
          'Type',
          'Amount',
          'Status',
        ],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.chequeReport,
      subtitle:
          'Pending Cheques: $_pendingCount\nTotal Pending: ${CurrencyFormatter.format(_pendingValue)}',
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
          AppLocalizations.of(context)!.chequeReport,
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
                  child: _cheques.isEmpty
                      ? Center(
                          child: Text(
                            AppLocalizations.of(context)!.noChequesFoundReport,
                          ),
                        )
                      : ListView.builder(
                          itemCount: _cheques.length,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          itemBuilder: (context, index) {
                            final c = _cheques[index];
                            final status = c['status']?.toString() ?? 'Unknown';
                            final isIssued =
                                c['cheque_type']?.toString().toLowerCase() ==
                                'issued';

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
                                    children: [
                                      Icon(
                                        isIssued
                                            ? Icons.file_upload_outlined
                                            : Icons.file_download_outlined,
                                        color: isIssued
                                            ? const Color(0xFFFF5F2D)
                                            : const Color(0xFF00D283),
                                      ),
                                      4.height,
                                      Text(
                                        isIssued
                                            ? AppLocalizations.of(context)!.out
                                            : AppLocalizations.of(context)!.in_,
                                        style: AppStyles.text10PxRegular(
                                          context,
                                        ),
                                      ),
                                    ],
                                  ),
                                  12.width,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          c['party_name'] ?? 'N/A',
                                          style: AppStyles.text14PxMedium(
                                            context,
                                          ),
                                          maxLines: 1,
                                        ),
                                        Text(
                                          '${AppLocalizations.of(context)!.no_}: ${c['cheque_number'] ?? 'N/A'}',
                                          style: AppStyles.text10PxRegular(
                                            context,
                                          ),
                                        ),
                                        Text(
                                          '${AppLocalizations.of(context)!.due}: ${DateHelper.format(context, DateTime.parse(c['due_date']))}',
                                          style:
                                              AppStyles.text10PxMedium(
                                                context,
                                              ).copyWith(
                                                color: AppColors.primaryColor,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'Rs. ${CurrencyFormatter.format(c['amount'])}',
                                        style: AppStyles.text14PxSemiBold(
                                          context,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _getStatusColor(
                                            status,
                                          ).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          status,
                                          style:
                                              AppStyles.text10PxSemiBold(
                                                context,
                                              ).copyWith(
                                                color: _getStatusColor(status),
                                              ),
                                        ),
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

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFF59E0B);
      case 'cleared':
        return const Color(0xFF00D283);
      case 'bounced':
        return const Color(0xFFFF4D4D);
      default:
        return Colors.grey;
    }
  }

  Widget _buildSummary(BuildContext context) {
    return Container(
      padding: 16.padAll,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2848),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _summaryCol(
            context,
            AppLocalizations.of(context)!.totalCheques,
            '${_cheques.length}',
          ),
          _summaryCol(
            context,
            AppLocalizations.of(context)!.pending,
            '$_pendingCount',
          ),
          _summaryCol(
            context,
            AppLocalizations.of(context)!.pendingVal,
            'Rs. ${CurrencyFormatter.format(_pendingValue, abbreviateLargeNumbers: true)}',
          ),
        ],
      ),
    );
  }

  Widget _summaryCol(BuildContext context, String l, String v) {
    return Column(
      children: [
        Text(
          l,
          style: AppStyles.text10PxRegular(
            context,
          ).copyWith(color: Colors.white70),
        ),
        Text(
          v,
          style: AppStyles.text14PxBold(context).copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
