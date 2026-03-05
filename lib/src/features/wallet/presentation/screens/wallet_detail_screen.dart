import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/wallet/domain/entities/wallet_entity.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_entity.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_filter.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_state.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_state.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/features/home/transactions/presentation/widgets/active_filter_bar.dart';
import 'package:ledgify/src/features/home/transactions/presentation/widgets/transaction_filter_sheet.dart';
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';
import 'package:pdf/widgets.dart' as pw;

@RoutePage()
class WalletDetailPage extends StatefulWidget {
  final WalletEntity wallet;

  const WalletDetailPage({super.key, required this.wallet});

  @override
  State<WalletDetailPage> createState() => _WalletDetailPageState();
}

class _WalletDetailPageState extends State<WalletDetailPage> {
  late final TransactionCubit _transactionCubit;

  @override
  void initState() {
    super.initState();
    _transactionCubit = getIt<TransactionCubit>();
    _transactionCubit.loadTransactions(
      filter: TransactionFilter(
        walletIds: [widget.wallet.id],
        paymentModes: widget.wallet.isSystem ? ['cash'] : null,
      ),
    );
    context.read<WalletCubit>().loadWallets();
  }

  @override
  void dispose() {
    _transactionCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocProvider.value(
      value: _transactionCubit,
      child: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          final cubit = context.read<TransactionCubit>();
          final baseFilter = TransactionFilter(
            walletIds: [widget.wallet.id],
            paymentModes: widget.wallet.isSystem ? ['cash'] : null,
          );
          final hasActiveFilter = cubit.currentFilter != baseFilter;

          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            appBar: AppBar(
              backgroundColor: theme.scaffoldBackgroundColor,
              elevation: 0,
              centerTitle: true,
              title: Text(
                AppLocalizations.of(context)!.walletDetail,
                style: AppStyles.text18PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              leading: IconButton(
                onPressed: () => context.router.pop(),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                  size: 20,
                ),
              ),
              actions: [
                IconButton(
                  icon: Badge(
                    isLabelVisible: hasActiveFilter,
                    backgroundColor: AppColors.neonRed,
                    child: Icon(
                      hasActiveFilter
                          ? Icons.filter_alt_rounded
                          : Icons.filter_alt_outlined,
                      color: hasActiveFilter
                          ? AppColors.primaryBlue
                          : (isDark ? Colors.white : AppColors.textPrimary),
                    ),
                  ),
                  onPressed: () => _showFilterBottomSheet(context),
                ),
                PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                  color: isDark ? AppColors.darkSurface : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  onSelected: (value) {
                    if (value == 'download') {
                      _downloadStatement(context);
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'download',
                      child: Row(
                        children: [
                          Icon(
                            Icons.picture_as_pdf_rounded,
                            size: 18,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                          8.width,
                          Text(
                            AppLocalizations.of(context)!.downloadStatement,
                            style: AppStyles.text14PxMedium(context).copyWith(
                              color: isDark
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                8.width,
              ],
            ),
            body: Column(
              children: [
                BlocBuilder<WalletCubit, WalletState>(
                  builder: (context, walletState) {
                    final wallet = walletState.wallets.firstWhere(
                      (w) => w.id == widget.wallet.id,
                      orElse: () => widget.wallet,
                    );
                    return _buildWalletHeaderCard(context, wallet);
                  },
                ),
                24.height,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: [
                      Icon(
                        Icons.history_rounded,
                        size: 18,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      8.width,
                      Text(
                        AppLocalizations.of(context)!.walletTransactions,
                        style: AppStyles.text14PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                12.height,
                if (hasActiveFilter)
                  ActiveFilterBar(
                    onClear: () {
                      _transactionCubit.loadTransactions(filter: baseFilter);
                    },
                  ),
                Expanded(
                  child: BlocBuilder<TransactionCubit, TransactionState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () =>
                            const Center(child: CircularProgressIndicator()),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        success: (transactions) =>
                            _buildTransactionList(transactions),
                        failure: (message) => _buildErrorState(message),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseFilter = TransactionFilter(walletIds: [widget.wallet.id]);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransactionFilterSheet(
        initialFilter: _transactionCubit.currentFilter,
        baseFilter: baseFilter,
        onApply: (filter) {
          final finalFilter = filter.copyWith(walletIds: baseFilter.walletIds);
          _transactionCubit.loadTransactions(filter: finalFilter);
        },
        isDark: isDark,
      ),
    );
  }

  Widget _buildWalletHeaderCard(BuildContext context, WalletEntity wallet) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: 24.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.account_balance_wallet_rounded,
                  size: 24,
                  color: AppColors.primaryBlue,
                ),
              ),
              16.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      wallet.name,
                      style: AppStyles.text18PxBold(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    if (widget.wallet.isSystem)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          AppLocalizations.of(context)!.systemWallet,
                          style: AppStyles.text10PxSemiBold(
                            context,
                          ).copyWith(color: AppColors.primaryBlue),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          24.height,
          Container(
            padding: 16.padAll,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurfaceLight
                  : AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  AppLocalizations.of(context)!.currentBalance,
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
                4.height,
                Text(
                  'Rs. ${CurrencyFormatter.format(wallet.balance, withDecimals: true)}',
                  style: AppStyles.text24PxBold(
                    context,
                  ).copyWith(color: AppColors.primaryBlue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList(List<TransactionEntity> transactions) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (transactions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history_toggle_off_rounded,
              size: 48,
              color: isDark
                  ? AppColors.darkTextSecondary.withValues(alpha: 0.5)
                  : AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            16.height,
            Text(
              AppLocalizations.of(context)!.noWalletTransactions,
              style: AppStyles.text14PxMedium(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      physics: const BouncingScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (_, __) => 12.height,
      itemBuilder: (context, index) {
        final tx = transactions[index];
        final isCredit = tx.isCredit;
        final sign = isCredit ? '+' : '-';
        final color = isCredit
            ? AppColors.positiveColor
            : AppColors.negativeColor;
        final icon = isCredit
            ? Icons.arrow_downward_rounded
            : Icons.arrow_upward_rounded;

        return GestureDetector(
          onTap: () =>
              context.router.push(TransactionDetailRoute(transaction: tx)),
          child: Container(
            padding: 16.padAll,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.borderLight,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                16.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tx.partyName ?? tx.categoryName ?? tx.type,
                        style: AppStyles.text14PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      4.height,
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              tx.type,
                              style: AppStyles.text10PxSemiBold(
                                context,
                              ).copyWith(color: AppColors.primaryBlue),
                            ),
                          ),
                          8.width,
                          if (tx.createdAt != null)
                            Text(
                              DateHelper.format(
                                context,
                                tx.createdAt!,
                                adFormat: 'dd MMM yyyy',
                                bsFormat: 'yyyy MMM dd',
                              ),
                              style: AppStyles.text10PxRegular(context)
                                  .copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                16.width,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$sign Rs. ${CurrencyFormatter.format(tx.amount)}',
                      style: AppStyles.text14PxBold(
                        context,
                      ).copyWith(color: color),
                    ),
                    if (tx.paymentMode != null) ...[
                      4.height,
                      Text(
                        (tx.paymentMode!).toUpperCase(),
                        style: AppStyles.text10PxMedium(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorState(String message) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: AppColors.neonRed),
          16.height,
          Text(
            AppLocalizations.of(context)!.failedLoadWalletTransactions,
            style: AppStyles.text16PxMedium(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          8.height,
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          24.height,
          TextButton.icon(
            onPressed: () => _transactionCubit.loadTransactions(
              filter: TransactionFilter(walletIds: [widget.wallet.id]),
            ),
            icon: const Icon(Icons.refresh_rounded),
            label: Text(AppLocalizations.of(context)!.retry),
          ),
        ],
      ),
    );
  }

  Future<void> _downloadStatement(BuildContext context) async {
    final state = context.read<TransactionCubit>().state;
    final transactions = state.maybeWhen(
      success: (txs) => txs,
      orElse: () => <TransactionEntity>[],
    );

    final wallet = widget.wallet;
    final l10n = AppLocalizations.of(context)!;
    final tables = <PdfTableData>[];

    final data = transactions.map((tx) {
      final date = tx.createdAt != null
          ? DateHelper.format(
              context,
              tx.createdAt!,
              adFormat: 'dd/MM/yyyy',
              bsFormat: 'yyyy-MM-dd',
            )
          : '--';
      final credit = tx.isCredit
          ? CurrencyFormatter.format(tx.amount - (tx.serviceCharge ?? 0))
          : '-';
      final debit = !tx.isCredit ? CurrencyFormatter.format(tx.amount) : '-';
      final payment = tx.paymentMethodLabel ?? tx.paymentMode ?? '-';
      return [
        date,
        _getLocalizedType(context, tx.type),
        credit,
        debit,
        payment,
      ];
    }).toList();

    tables.add(
      PdfTableData(
        headers: [l10n.date, l10n.type, l10n.credit, l10n.debit, l10n.payment],
        data: data,
        cellAlignments: {
          0: pw.Alignment.centerLeft,
          1: pw.Alignment.centerLeft,
          2: pw.Alignment.centerRight,
          3: pw.Alignment.centerRight,
          4: pw.Alignment.centerLeft,
        },
      ),
    );

    final subtitle =
        'Current Balance: Rs. ${CurrencyFormatter.format(wallet.balance)}';

    await PdfReportHelper.downloadReport(
      context,
      title: '${l10n.walletStatement} - ${wallet.name}',
      subtitle: subtitle,
      tables: tables,
      usePrintPreview: true,
    );
  }

  String _getLocalizedType(BuildContext context, String type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type.toLowerCase()) {
      case 'sale':
        return l10n.sales;
      case 'purchase':
        return l10n.purchase;
      case 'expense':
      case 'expenses':
        return l10n.expenses;
      case 'receive in':
        return l10n.addReceiveIn;
      case 'payout':
        return l10n.addPayout;
      case 'sales return':
        return l10n.salesReturn;
      case 'purchase return':
        return l10n.purchaseReturn;
      default:
        return type;
    }
  }
}
