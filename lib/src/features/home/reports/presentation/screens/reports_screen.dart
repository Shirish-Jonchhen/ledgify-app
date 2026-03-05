import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';

@RoutePage()
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: false,
        title: Text(
          AppLocalizations.of(context)!.reports,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          _sectionHeader(
            context,
            AppLocalizations.of(context)!.financialReports,
          ),
          16.height,
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.transactionSummary,
            subtitle: AppLocalizations.of(context)!.transactionSummaryDesc,
            icon: Icons.bar_chart_rounded,
            iconColor: const Color(0xFF2E63FF),
            onTap: () =>
                context.router.push(const TransactionSummaryReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.profitLoss,
            subtitle: AppLocalizations.of(context)!.profitLossDesc,
            icon: Icons.trending_up_rounded,
            iconColor: const Color(0xFF00D283),
            onTap: () => context.router.push(const ProfitLossReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.partyLedger,
            subtitle: AppLocalizations.of(context)!.partyLedgerDesc,
            icon: Icons.menu_book_rounded,
            iconColor: const Color(0xFF8B5CF6),
            onTap: () => context.router.push(const PartyLedgerReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.taxReport,
            subtitle: AppLocalizations.of(context)!.taxReportDesc,
            icon: Icons.gavel_rounded,
            iconColor: const Color(0xFFFF5F2D),
            onTap: () => context.router.push(const TaxReportRoute()),
          ),
          24.height,
          _sectionHeader(context, AppLocalizations.of(context)!.salesInventory),
          16.height,
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.salesPurchase,
            subtitle: AppLocalizations.of(context)!.salesPurchaseDesc,
            icon: Icons.receipt_long_rounded,
            iconColor: const Color(0xFF14B8A6),
            onTap: () => context.router.push(const SalesPurchaseReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.stockReport,
            subtitle: AppLocalizations.of(context)!.stockReportDesc,
            icon: Icons.inventory_2_rounded,
            iconColor: const Color(0xFFF59E0B),
            onTap: () => context.router.push(const StockReportRoute()),
          ),
          24.height,
          _sectionHeader(context, AppLocalizations.of(context)!.bankingOthers),
          16.height,
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.cashBankBook,
            subtitle: AppLocalizations.of(context)!.cashBankBookDesc,
            icon: Icons.account_balance_rounded,
            iconColor: const Color(0xFF06B6D4),
            onTap: () => context.router.push(const CashBankBookReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.outstandingReport,
            subtitle: AppLocalizations.of(context)!.outstandingReportDesc,
            icon: Icons.account_balance_wallet_rounded,
            iconColor: const Color(0xFFFF5F2D),
            onTap: () => context.router.push(const OutstandingReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.chequeReport,
            subtitle: AppLocalizations.of(context)!.chequeReportDesc,
            icon: Icons.payments_rounded,
            iconColor: const Color(0xFFEC4899),
            onTap: () => context.router.push(const ChequeReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.dayBook,
            subtitle: AppLocalizations.of(context)!.dayBookDesc,
            icon: Icons.calendar_today_rounded,
            iconColor: const Color(0xFF8B5CF6),
            onTap: () => context.router.push(const DayBookReportRoute()),
          ),
          _reportTile(
            context,
            label: AppLocalizations.of(context)!.expenseCategory,
            subtitle: AppLocalizations.of(context)!.expenseCategoryDesc,
            icon: Icons.pie_chart_rounded,
            iconColor: const Color(0xFFF59E0B),
            onTap: () =>
                context.router.push(const ExpenseCategoryReportRoute()),
          ),
          40.height,
        ],
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: AppStyles.text14PxSemiBold(context).copyWith(
        color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
      ),
    );
  }

  Widget _reportTile(
    BuildContext context, {
    required String label,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        title: Text(
          label,
          style: AppStyles.text14PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        subtitle: Text(
          subtitle,
          style: AppStyles.text12PxRegular(context).copyWith(
            color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: isDark ? const Color(0xFF5E6B7A) : AppColors.textSecondary,
        ),
        onTap: onTap,
      ),
    );
  }
}
