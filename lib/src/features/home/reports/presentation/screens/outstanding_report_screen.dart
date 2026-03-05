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
class OutstandingReportPage extends StatefulWidget {
  const OutstandingReportPage({super.key});

  @override
  State<OutstandingReportPage> createState() => _OutstandingReportPageState();
}

class _OutstandingReportPageState extends State<OutstandingReportPage>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true;
  late TabController _tabController;

  List<_PartyOutstanding> _receivables = [];
  List<_PartyOutstanding> _payables = [];
  double _totalReceivable = 0;
  double _totalPayable = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);

    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) {
        setState(() => _isLoading = false);
        return;
      }

      // Fetch all parties with non-zero balance
      final rows = await DatabaseHelper.rawQuery(
        '''
        SELECT id, name, balance, phone_number
        FROM parties
        WHERE organization_id = ?
          AND balance != 0
        ORDER BY ABS(balance) DESC
      ''',
        [orgId],
      );

      final receivables = <_PartyOutstanding>[];
      final payables = <_PartyOutstanding>[];
      double totalRec = 0;
      double totalPay = 0;

      for (final row in rows) {
        final balance = _dbl(row['balance']);
        final party = _PartyOutstanding(
          id: row['id']?.toString() ?? '',
          name: row['name']?.toString() ?? 'Unknown',
          phone: row['phone_number']?.toString(),
          balance: balance.abs(),
        );

        if (balance > 0) {
          // Positive balance = party owes you (To Receive)
          receivables.add(party);
          totalRec += balance;
        } else {
          // Negative balance = you owe party (To Pay)
          payables.add(party);
          totalPay += balance.abs();
        }
      }

      if (!mounted) return;
      setState(() {
        _receivables = receivables;
        _payables = payables;
        _totalReceivable = totalRec;
        _totalPayable = totalPay;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading outstanding report: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  double _dbl(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0;
  }

  Future<void> _downloadPdf(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final tables = <PdfTableData>[];

    if (_receivables.isNotEmpty) {
      tables.add(
        PdfTableData(
          title: l10n.remainingToReceive,
          headers: ['Party Name', 'Phone', 'Amount (Rs)'],
          data: _receivables
              .map(
                (r) => [
                  r.name,
                  r.phone ?? '-',
                  CurrencyFormatter.format(r.balance),
                ],
              )
              .toList(),
        ),
      );
    }

    if (_payables.isNotEmpty) {
      tables.add(
        PdfTableData(
          title: l10n.remainingToPay,
          headers: ['Party Name', 'Phone', 'Amount (Rs)'],
          data: _payables
              .map(
                (p) => [
                  p.name,
                  p.phone ?? '-',
                  CurrencyFormatter.format(p.balance),
                ],
              )
              .toList(),
        ),
      );
    }

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.outstandingReport,
      tables: tables,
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
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppLocalizations.of(context)!.outstandingReport,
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
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A2139) : const Color(0xFFF1F3F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: isDark
                    ? const Color(0xFF2D62FE)
                    : AppColors.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              unselectedLabelColor: isDark
                  ? const Color(0xFF8C93A3)
                  : AppColors.textSecondary,
              labelStyle: AppStyles.text14PxMedium(context),
              unselectedLabelStyle: AppStyles.text14PxRegular(context),
              dividerColor: Colors.transparent,
              tabs: [
                Tab(text: AppLocalizations.of(context)!.remainingToReceive),
                Tab(text: AppLocalizations.of(context)!.remainingToPay),
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                16.height,
                // Summary cards
                _buildSummaryRow(context),
                16.height,
                // Tab content
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildPartyList(
                        context,
                        _receivables,
                        const Color(0xFF00D283),
                        AppLocalizations.of(context)!.noReceivables,
                      ),
                      _buildPartyList(
                        context,
                        _payables,
                        const Color(0xFFFF4D4D),
                        AppLocalizations.of(context)!.noPayables,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSummaryRow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: 16.padAll,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2139) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: isDark
                    ? null
                    : Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00D283).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_downward_rounded,
                          color: Color(0xFF00D283),
                          size: 16,
                        ),
                      ),
                      8.width,
                      Text(
                        AppLocalizations.of(context)!.remainingToReceive,
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  8.height,
                  Text(
                    'Rs. ${CurrencyFormatter.format(_totalReceivable, abbreviateLargeNumbers: true)}',
                    style: AppStyles.text16PxBold(
                      context,
                    ).copyWith(color: const Color(0xFF00D283)),
                  ),
                  4.height,
                  Text(
                    AppLocalizations.of(context)!.nParties(_receivables.length),
                    style: AppStyles.text12PxRegular(context).copyWith(
                      color: isDark
                          ? const Color(0xFF8C93A3)
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          12.width,
          Expanded(
            child: Container(
              padding: 16.padAll,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2139) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: isDark
                    ? null
                    : Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF4D4D).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_upward_rounded,
                          color: Color(0xFFFF4D4D),
                          size: 16,
                        ),
                      ),
                      8.width,
                      Text(
                        AppLocalizations.of(context)!.remainingToPay,
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  8.height,
                  Text(
                    'Rs. ${CurrencyFormatter.format(_totalPayable, abbreviateLargeNumbers: true)}',
                    style: AppStyles.text16PxBold(
                      context,
                    ).copyWith(color: const Color(0xFFFF4D4D)),
                  ),
                  4.height,
                  Text(
                    AppLocalizations.of(context)!.nParties(_payables.length),
                    style: AppStyles.text12PxRegular(context).copyWith(
                      color: isDark
                          ? const Color(0xFF8C93A3)
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartyList(
    BuildContext context,
    List<_PartyOutstanding> parties,
    Color amountColor,
    String emptyMessage,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (parties.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              color: isDark ? const Color(0xFF5E6B7A) : AppColors.textSecondary,
              size: 48,
            ),
            16.height,
            Text(
              emptyMessage,
              style: AppStyles.text16PxMedium(context).copyWith(
                color: isDark
                    ? const Color(0xFF8C93A3)
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: parties.length,
      itemBuilder: (context, index) {
        final party = parties[index];
        final initial = party.name.isNotEmpty
            ? party.name[0].toUpperCase()
            : '?';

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
              CircleAvatar(
                radius: 20,
                backgroundColor: amountColor.withOpacity(0.1),
                child: Text(
                  initial,
                  style: AppStyles.text14PxSemiBold(
                    context,
                  ).copyWith(color: amountColor),
                ),
              ),
              12.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      party.name,
                      style: AppStyles.text14PxMedium(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    if (party.phone != null && party.phone!.isNotEmpty)
                      Text(
                        party.phone!,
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
                'Rs. ${CurrencyFormatter.format(party.balance)}',
                style: AppStyles.text14PxSemiBold(
                  context,
                ).copyWith(color: amountColor),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PartyOutstanding {
  final String id;
  final String name;
  final String? phone;
  final double balance;

  const _PartyOutstanding({
    required this.id,
    required this.name,
    this.phone,
    required this.balance,
  });
}
