import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'dart:typed_data';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';

import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_entity.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_sale_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_purchase_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_payment_in_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_payment_out_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_sales_return_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_purchase_return_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_expense_screen.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_line_item.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_state.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/core/localization/calendar_cubit.dart';

import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_filter.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import '../widgets/transaction_filter_sheet.dart';
import '../widgets/active_filter_bar.dart';
import 'package:ledgify/src/core/helper/pdf_report_helper.dart';
import 'package:pdf/widgets.dart' as pw;

@RoutePage()
class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  bool _isFabOpen = false;
  OverlayEntry? _fabOverlay;
  final List<_TransactionOption> _transactionOptions = const [
    _TransactionOption(label: 'addSale', icon: Icons.shopping_cart),
    _TransactionOption(label: 'salesReturn', icon: Icons.assignment_return),
    _TransactionOption(label: 'addPurchase', icon: Icons.shopping_bag),
    _TransactionOption(
      label: 'purchaseReturn',
      icon: Icons.keyboard_return_rounded,
    ),
    _TransactionOption(label: 'addExpense', icon: Icons.receipt_long),
    _TransactionOption(label: 'addReceiveIn', icon: Icons.handshake),
    _TransactionOption(label: 'addPayout', icon: Icons.money_off_csred_rounded),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionCubit>().loadTransactions();
      context.read<PartyCubit>().loadParties();
      context.read<BankCubit>().loadBanks();
      context.read<WalletCubit>().loadWallets();
    });
  }

  @override
  void dispose() {
    _fabOverlay?.remove();
    _fabOverlay = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<CalendarCubit>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: false,
        title: Text(
          AppLocalizations.of(context)!.transactions,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        actions: [
          IconButton(
            onPressed: () => _showFilterBottomSheet(context),
            icon: Icon(
              Icons.filter_list_rounded,
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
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
                        color: isDark ? Colors.white : AppColors.textPrimary,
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
      body: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          if (state is TransactionStateFailure) {
            return _buildErrorState(context, state.message);
          }
          if (state is TransactionStateSuccess) {
            return _buildTransactionList(state.transactions);
          }
          return _buildSkeletonLoader();
        },
      ),
      floatingActionButton: _isFabOpen
          ? null
          : FloatingActionButton(
              onPressed: _toggleFab,
              tooltip: AppLocalizations.of(context)!.addTransaction,
              backgroundColor: AppColors.primaryBlue,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
    );
  }

  Widget _buildTransactionList(List<TransactionEntity> transactions) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cubit = context.read<TransactionCubit>();
    final hasActiveFilter = cubit.currentFilter != TransactionFilter.empty();

    return Column(
      children: [
        if (hasActiveFilter)
          ActiveFilterBar(onClear: () => cubit.clearFilter()),
        Expanded(
          child: transactions.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  physics: const BouncingScrollPhysics(),
                  itemCount: transactions.length,
                  separatorBuilder: (_, __) => 12.height,
                  itemBuilder: (context, index) {
                    final tx = transactions[index];
                    final lineItems = cubit.lineItemsFor(tx.id);
                    final normalizedType = tx.type.toLowerCase();
                    final isSale = normalizedType == 'sale';
                    final isPurchase = normalizedType == 'purchase';
                    final remaining = (tx.totalAmount - tx.amount).clamp(
                      0,
                      double.infinity,
                    );

                    return Slidable(
                      key: ValueKey(tx.id),
                      closeOnScroll: true,
                      endActionPane: ActionPane(
                        motion: const DrawerMotion(),
                        extentRatio: 0.25,
                        children: [
                          SlidableAction(
                            onPressed: (_) => _handleDeleteTransaction(tx),
                            backgroundColor: AppColors.neonRed,
                            foregroundColor: Colors.white,
                            icon: Icons.delete_outline_rounded,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                          ),
                        ],
                      ),
                      child: GestureDetector(
                        onTap: () => context.router.push(
                          TransactionDetailRoute(transaction: tx),
                        ),
                        child: Container(
                          padding: 16.padAll,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkSurface
                                : AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: isDark
                                ? null
                                : [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.03),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                            border: isDark
                                ? Border.all(
                                    color: AppColors.darkBorder,
                                    width: 1,
                                  )
                                : Border.all(color: AppColors.borderLight),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color:
                                          (tx.isCredit
                                                  ? AppColors.neonGreen
                                                  : AppColors.neonRed)
                                              .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      tx.isCredit
                                          ? Icons.arrow_downward_rounded
                                          : Icons.arrow_upward_rounded,
                                      color: tx.isCredit
                                          ? AppColors.neonGreen
                                          : AppColors.neonRed,
                                      size: 20,
                                    ),
                                  ),
                                  12.width,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              _getLocalizedType(
                                                context,
                                                tx.type,
                                              ),
                                              style:
                                                  AppStyles.text16PxSemiBold(
                                                    context,
                                                  ).copyWith(
                                                    color: isDark
                                                        ? Colors.white
                                                        : AppColors.textPrimary,
                                                  ),
                                            ),
                                            Text(
                                              '${tx.isCredit ? '+' : '-'} Rs. ${CurrencyFormatter.format(tx.isCredit ? (tx.amount - (tx.serviceCharge ?? 0)) : tx.amount)}',
                                              style:
                                                  AppStyles.text14PxBold(
                                                    context,
                                                  ).copyWith(
                                                    color: tx.isCredit
                                                        ? AppColors.neonGreen
                                                        : AppColors.neonRed,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        4.height,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      tx.partyName ??
                                                          AppLocalizations.of(
                                                            context,
                                                          )!.unknownParty,
                                                      style:
                                                          AppStyles.text12PxMedium(
                                                            context,
                                                          ).copyWith(
                                                            color: isDark
                                                                ? Colors.white70
                                                                : AppColors
                                                                      .textPrimary,
                                                          ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  if (tx.paymentMethodLabel !=
                                                      null) ...[
                                                    8.width,
                                                    Flexible(
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 7,
                                                              vertical: 2,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color:
                                                              (isDark
                                                                      ? Colors
                                                                            .white
                                                                      : AppColors
                                                                            .primaryBlue)
                                                                  .withOpacity(
                                                                    0.05,
                                                                  ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                5,
                                                              ),
                                                          border: Border.all(
                                                            color:
                                                                (isDark
                                                                        ? Colors
                                                                              .white
                                                                        : AppColors
                                                                              .primaryBlue)
                                                                    .withOpacity(
                                                                      0.1,
                                                                    ),
                                                          ),
                                                        ),
                                                        child: Text(
                                                          tx.paymentMethodLabel!,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              AppStyles.text10PxMedium(
                                                                context,
                                                              ).copyWith(
                                                                color: isDark
                                                                    ? Colors
                                                                          .white70
                                                                    : AppColors
                                                                          .primaryBlue,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                            8.width,
                                            Text(
                                              (tx.transactionDate ??
                                                          tx.createdAt) !=
                                                      null
                                                  ? DateHelper.format(
                                                      context,
                                                      (tx.transactionDate ??
                                                          tx.createdAt)!,
                                                    )
                                                  : '--',
                                              style:
                                                  AppStyles.text10PxRegular(
                                                    context,
                                                  ).copyWith(
                                                    color: isDark
                                                        ? AppColors
                                                              .darkTextSecondary
                                                        : AppColors
                                                              .textSecondary,
                                                  ),
                                            ),
                                            if (tx.photo != null) ...[
                                              8.width,
                                              InkWell(
                                                onTap: () => _showImageDialog(
                                                  context,
                                                  tx.photo!,
                                                ),
                                                child: Icon(
                                                  Icons.attachment_rounded,
                                                  size: 14,
                                                  color: isDark
                                                      ? AppColors
                                                            .darkTextSecondary
                                                      : AppColors.textSecondary,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        4.height,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  AppLocalizations.of(
                                                    context,
                                                  )!.totalBill,
                                                  style:
                                                      AppStyles.text10PxRegular(
                                                        context,
                                                      ).copyWith(
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkTextSecondary
                                                            : AppColors
                                                                  .textSecondary,
                                                      ),
                                                ),
                                                Text(
                                                  'Rs. ${CurrencyFormatter.format(tx.totalAmount)}',
                                                  style:
                                                      AppStyles.text12PxSemiBold(
                                                        context,
                                                      ).copyWith(
                                                        color: isDark
                                                            ? Colors.white
                                                            : AppColors
                                                                  .textPrimary,
                                                      ),
                                                ),
                                                if ((tx.additionalCharge ?? 0) >
                                                        0 ||
                                                    (tx.serviceCharge ?? 0) >
                                                        0) ...[
                                                  2.height,
                                                  Text(
                                                    AppLocalizations.of(
                                                      context,
                                                    )!.inclCharges(
                                                      CurrencyFormatter.format(
                                                        (tx.additionalCharge ??
                                                                0) +
                                                            (tx.serviceCharge ??
                                                                0),
                                                      ),
                                                    ),
                                                    style:
                                                        AppStyles.text10PxRegular(
                                                          context,
                                                        ).copyWith(
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkTextSecondary
                                                              : AppColors
                                                                    .textSecondary,
                                                        ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                            if (isSale || isPurchase)
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    isPurchase
                                                        ? AppLocalizations.of(
                                                            context,
                                                          )!.remaining
                                                        : AppLocalizations.of(
                                                            context,
                                                          )!.pending,
                                                    style:
                                                        AppStyles.text10PxRegular(
                                                          context,
                                                        ).copyWith(
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkTextSecondary
                                                              : AppColors
                                                                    .textSecondary,
                                                        ),
                                                  ),
                                                  Text(
                                                    'Rs. ${CurrencyFormatter.format(remaining)}',
                                                    style:
                                                        AppStyles.text12PxSemiBold(
                                                          context,
                                                        ).copyWith(
                                                          color: remaining > 0
                                                              ? AppColors
                                                                    .warningColor
                                                              : AppColors
                                                                    .positiveColor,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                          ],
                                        ),
                                        if (tx.notes != null &&
                                            tx.notes!.isNotEmpty) ...[
                                          4.height,
                                          Text(
                                            tx.notes!,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style:
                                                AppStyles.text12PxRegular(
                                                  context,
                                                ).copyWith(
                                                  color: isDark
                                                      ? AppColors
                                                            .darkTextSecondary
                                                      : AppColors.textSecondary,
                                                ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              if (lineItems.isNotEmpty) ...[
                                12.height,
                                Divider(
                                  height: 1,
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.borderLight,
                                ),
                                8.height,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: lineItems
                                      .map(
                                        (item) =>
                                            _buildLineItemRow(context, item),
                                      )
                                      .toList(),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 64,
            color: isDark
                ? AppColors.darkTextSecondary.withOpacity(0.5)
                : AppColors.textSecondary.withOpacity(0.5),
          ),
          16.height,
          Text(
            AppLocalizations.of(context)!.noTransactions,
            style: AppStyles.text16PxMedium(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          8.height,
          Text(
            AppLocalizations.of(context)!.adjustFilters,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary.withOpacity(0.7)
                  : AppColors.textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: AppColors.neonRed),
          16.height,
          Text(
            AppLocalizations.of(context)!.unableToLoadTransactions,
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
          SizedBox(
            width: 140,
            child: AppButton(
              title: AppLocalizations.of(context)!.tryAgain,
              onPressed: () =>
                  context.read<TransactionCubit>().loadTransactions(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonLoader() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Column(
        children: List.generate(
          6,
          (_) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: isDark
                    ? Border.all(color: AppColors.darkBorder)
                    : Border.all(color: AppColors.borderLight),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _toggleFab() {
    setState(() {
      _isFabOpen = !_isFabOpen;
    });
    if (_isFabOpen) {
      _showFabOverlay();
    } else {
      _removeFabOverlay();
    }
  }

  void _showFabOverlay() {
    if (_fabOverlay != null) return;
    final overlay = Overlay.of(context, rootOverlay: true);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    _fabOverlay = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: _toggleFab,
              child: Container(color: Colors.black.withOpacity(0.6)),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 64,
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ..._transactionOptions
                      .map(
                        (option) => Material(
                          color: AppColors.transparent,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _getLocalizedOptionLabel(
                                    context,
                                    option.label,
                                  ),
                                  style: AppStyles.text14PxMedium(
                                    context,
                                  ).copyWith(color: Colors.white),
                                ),
                                12.width,
                                FloatingActionButton.small(
                                  heroTag: 'overlay_${option.label}',
                                  backgroundColor: isDark
                                      ? AppColors.darkSurfaceLight
                                      : Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  onPressed: () =>
                                      _selectTransactionOption(option),
                                  elevation: 2,
                                  child: Icon(
                                    option.icon,
                                    size: 20,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  FloatingActionButton(
                    onPressed: _toggleFab,
                    tooltip: 'Add transaction',
                    backgroundColor: AppColors.primaryBlue,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    overlay.insert(_fabOverlay!);
  }

  void _removeFabOverlay() {
    _fabOverlay?.remove();
    _fabOverlay = null;
  }

  void _selectTransactionOption(_TransactionOption option) {
    _toggleFab();
    if (option.label == 'addSale') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddSalePage()));
      return;
    }
    if (option.label == 'salesReturn') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddSalesReturnPage()));
      return;
    }
    if (option.label == 'addExpense') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddExpensePage()));
      return;
    }
    if (option.label == 'addPurchase') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddPurchasePage()));
      return;
    }
    if (option.label == 'purchaseReturn') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddPurchaseReturnPage()));
      return;
    }
    if (option.label == 'addReceiveIn') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddPaymentInPage()));
      return;
    }
    if (option.label == 'addPayout') {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddPaymentOutPage()));
      return;
    }
    SnackBarUtils.warning(
      context,
      AppLocalizations.of(context)!.actionNotImplemented(option.label),
    );
  }

  Future<void> _handleDeleteTransaction(TransactionEntity transaction) async {
    final confirmed = await _confirmDeleteTransaction(transaction);
    if (confirmed != true) return;

    if (!mounted) return;
    final result = await context.read<TransactionCubit>().deleteTransaction(
      transaction.id,
    );
    if (!mounted) return;
    result.fold((error) => SnackBarUtils.show(context, _mapError(error)), (_) {
      context.read<TransactionCubit>().loadTransactions();
      context.read<DashboardCubit>().loadDashboardData();
      context.read<InventoryCubit>().loadProducts();
      context.read<PartyCubit>().loadParties();
      context.read<WalletCubit>().loadWallets();
      context.read<BankCubit>().loadBanks();
      SnackBarUtils.error(
        context,
        AppLocalizations.of(
          context,
        )!.deletedSuccess(_getLocalizedType(context, transaction.type)),
      );
    });
  }

  Future<bool?> _confirmDeleteTransaction(TransactionEntity transaction) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.of(context)!.deleteTransaction,
          style: AppStyles.text18PxBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        content: Text(
          AppLocalizations.of(
            context,
          )!.deleteConfirm(_getLocalizedType(context, transaction.type)),
          style: AppStyles.text14PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: const TextStyle(color: AppColors.neonRed),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLineItemRow(BuildContext context, TransactionLineItem item) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final quantityValue = item.quantity;
    final formattedQuantity = quantityValue % 1 == 0
        ? quantityValue.toInt().toString()
        : quantityValue.toStringAsFixed(2);
    final quantityText = item.unitName?.isNotEmpty == true
        ? '$formattedQuantity ${item.unitName}'
        : formattedQuantity;

    final lineTotal = item.totalPrice;
    final priceText = lineTotal != null
        ? 'Rs. ${CurrencyFormatter.format(lineTotal, withDecimals: true)}'
        : 'Rs. --';

    return Padding(
      padding: const EdgeInsets.only(top: 6.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${item.productName ?? AppLocalizations.of(context)!.inventory} · $quantityText',
              style: AppStyles.text12PxRegular(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            priceText,
            style: AppStyles.text12PxMedium(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  String _mapError(AppError error) => error.when(
    serverError: (message) => message,
    noInternet: () => AppLocalizations.of(context)!.noInternet,
  );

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

  String _getLocalizedOptionLabel(BuildContext context, String labelKey) {
    final l10n = AppLocalizations.of(context)!;
    switch (labelKey) {
      case 'addSale':
        return l10n.addSale;
      case 'salesReturn':
        return l10n.salesReturn;
      case 'addPurchase':
        return l10n.addPurchase;
      case 'purchaseReturn':
        return l10n.purchaseReturn;
      case 'addExpense':
        return l10n.addExpense;
      case 'addReceiveIn':
        return l10n.addReceiveIn;
      case 'addPayout':
        return l10n.addPayout;
      default:
        return labelKey;
    }
  }

  void _showFilterBottomSheet(BuildContext context) {
    final cubit = context.read<TransactionCubit>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransactionFilterSheet(
        initialFilter: cubit.currentFilter,
        baseFilter: const TransactionFilter(),
        onApply: (filter) {
          cubit.loadTransactions(filter: filter);
        },
        isDark: isDark,
      ),
    );
  }

  void _showImageDialog(BuildContext context, Uint8List imageBytes) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.7,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(imageBytes, fit: BoxFit.contain),
                  ),
                ),
                16.height,
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.black),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _downloadStatement(BuildContext context) async {
    final state = context.read<TransactionCubit>().state;
    final transactions = state.maybeWhen(
      success: (txs) => txs,
      orElse: () => <TransactionEntity>[],
    );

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

    await PdfReportHelper.downloadReport(
      context,
      title: l10n.transactionStatement,
      tables: tables,
      usePrintPreview: true,
    );
  }
}

class _TransactionOption {
  final String label;
  final IconData icon;

  const _TransactionOption({required this.label, required this.icon});
}
