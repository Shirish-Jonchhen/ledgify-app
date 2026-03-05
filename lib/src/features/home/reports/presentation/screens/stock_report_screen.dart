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
class StockReportPage extends StatefulWidget {
  const StockReportPage({super.key});

  @override
  State<StockReportPage> createState() => _StockReportPageState();
}

class _StockReportPageState extends State<StockReportPage> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _products = [];
  double _totalValue = 0;
  int _lowStockCount = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;

    final rows = await DatabaseHelper.query(
      'products',
      where: 'organization_id = ?',
      whereArgs: [orgId],
      orderBy: 'name ASC',
    );

    double value = 0;
    int low = 0;
    for (final row in rows) {
      final stock = _dbl(row['stock']);
      final cost = _dbl(row['cost_price']);
      value += (stock * cost);
      if (stock < 10) low++; // Assuming 10 as low stock threshold for now
    }

    setState(() {
      _products = rows;
      _totalValue = value;
      _lowStockCount = low;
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

    final data = _products.map((p) {
      final stock = _dbl(p['stock']);
      final cost = _dbl(p['cost_price']);
      final val = stock * cost;
      return <String>[
        p['name']?.toString() ?? '',
        CurrencyFormatter.format(cost),
        stock.toStringAsFixed(0),
        CurrencyFormatter.format(val),
      ];
    }).toList();

    tables.add(
      PdfTableData(
        headers: ['Product Name', 'Cost (Rs)', 'Stock', 'Total Value (Rs)'],
        data: data,
      ),
    );

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.stockReport,
      subtitle:
          'Total Items: ${_products.length}\nLow Stock Items: $_lowStockCount\nInventory Value: ${CurrencyFormatter.format(_totalValue)}',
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
          AppLocalizations.of(context)!.stockReport,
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
                    itemCount: _products.length,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    itemBuilder: (context, index) {
                      final p = _products[index];
                      final stock = _dbl(p['stock']);
                      final isLow = stock < 10;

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
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.inventory_2_outlined,
                                color: AppColors.primaryColor,
                                size: 20,
                              ),
                            ),
                            12.width,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p['name'] ?? '',
                                    style: AppStyles.text14PxMedium(context),
                                  ),
                                  Text(
                                    '${AppLocalizations.of(context)!.cost}: Rs. ${CurrencyFormatter.format(p['cost_price'])}',
                                    style: AppStyles.text10PxRegular(context),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${stock.toStringAsFixed(0)} ${AppLocalizations.of(context)!.units}',
                                  style: AppStyles.text14PxSemiBold(context)
                                      .copyWith(
                                        color: isLow
                                            ? const Color(0xFFFF4D4D)
                                            : const Color(0xFF00D283),
                                      ),
                                ),
                                Text(
                                  '${AppLocalizations.of(context)!.val}: Rs. ${CurrencyFormatter.format(stock * _dbl(p['cost_price']))}',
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
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryColor, const Color(0xFF4F75FF)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _summaryBox(
            context,
            AppLocalizations.of(context)!.totalValue,
            'Rs. ${CurrencyFormatter.format(_totalValue, abbreviateLargeNumbers: true)}',
          ),
          _summaryBox(
            context,
            AppLocalizations.of(context)!.lowStock,
            AppLocalizations.of(context)!.nItems('$_lowStockCount'),
          ),
        ],
      ),
    );
  }

  Widget _summaryBox(BuildContext context, String label, String value) {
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
          value,
          style: AppStyles.text16PxBold(context).copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
