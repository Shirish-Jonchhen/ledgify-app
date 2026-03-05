import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_entity.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_line_item.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/localization/calendar_cubit.dart';

@RoutePage()
class TransactionDetailPage extends StatelessWidget {
  final TransactionEntity transaction;

  const TransactionDetailPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    context.watch<CalendarCubit>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final lineItems = context.read<TransactionCubit>().lineItemsFor(
      transaction.id,
    );

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.transactionDetail,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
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
            onPressed: () => _showDeleteConfirmation(context),
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.negativeColor,
            ),
          ),
          12.width,
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          children: [
            _buildStatusCard(context),
            24.height,
            _buildPartyCard(context),
            if (lineItems.isNotEmpty) ...[
              24.height,
              _buildItemsList(context, lineItems),
            ],
            24.height,
            _buildFinancialBreakdown(context, lineItems),
            24.height,
            _buildPaymentMethodCard(context),
            if (transaction.notes != null && transaction.notes!.isNotEmpty) ...[
              24.height,
              _buildNotesCard(context),
            ],
            if (transaction.photo != null) ...[
              24.height,
              _buildPhotoCard(context),
            ],
            32.height,
            _buildTransactionIdFooter(context),
            40.height,
          ],
        ),
      ),
    );
  }

  // ─── Status Card ───────────────────────────────────────────────────

  Widget _buildStatusCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCredit = transaction.isCredit;
    final accentColor = isCredit
        ? AppColors.positiveColor
        : AppColors.negativeColor;

    return Container(
      width: double.infinity,
      padding: 24.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              transaction.type.toUpperCase(),
              style: AppStyles.text12PxSemiBold(
                context,
              ).copyWith(color: accentColor, letterSpacing: 1.2),
            ),
          ),
          16.height,
          Text(
            CurrencyFormatter.format(transaction.totalAmount),
            style: AppStyles.text32PxBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          4.height,
          Text(
            AppLocalizations.of(context)!.totalAmount,
            style: AppStyles.text12PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          12.height,
          Text(
            DateHelper.format(
              context,
              transaction.transactionDate ??
                  transaction.createdAt ??
                  DateTime.now(),
            ),
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          // Payment status
          if ((transaction.paidAmount ?? 0) > 0 &&
              transaction.paidAmount != transaction.totalAmount) ...[
            16.height,
            const Divider(),
            16.height,
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.paidAmount,
              CurrencyFormatter.format(transaction.paidAmount ?? 0),
              valueColor: AppColors.positiveColor,
            ),
            8.height,
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.pendingBalance,
              CurrencyFormatter.format(
                transaction.totalAmount - (transaction.paidAmount ?? 0),
              ),
              valueColor: AppColors.negativeColor,
            ),
          ],
        ],
      ),
    );
  }

  // ─── Party Card ────────────────────────────────────────────────────

  Widget _buildPartyCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.primaryBlue,
            ),
          ),
          16.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.partyCustomer,
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
                4.height,
                Text(
                  transaction.partyName ?? 'N/A',
                  style: AppStyles.text16PxSemiBold(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (transaction.categoryName != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                transaction.categoryName!,
                style: AppStyles.text10PxSemiBold(
                  context,
                ).copyWith(color: AppColors.primaryBlue),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ─── Items List with per-item discount ─────────────────────────────

  Widget _buildItemsList(
    BuildContext context,
    List<TransactionLineItem> items,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long_rounded,
                size: 18,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              8.width,
              Text(
                AppLocalizations.of(context)!.itemsProducts,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${items.length} ${AppLocalizations.of(context)!.addItem.split(' ').first}',
                  style: AppStyles.text10PxSemiBold(
                    context,
                  ).copyWith(color: AppColors.primaryBlue),
                ),
              ),
            ],
          ),
          16.height,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, _a) => Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: const Divider(height: 1),
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              final grossPrice = (item.quantity) * (item.unitPrice ?? 0);
              final hasDiscount = item.discount != null && item.discount! > 0;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Item number badge
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurfaceLight
                              : AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: AppStyles.text12PxSemiBold(context).copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      12.width,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.productName ??
                                  AppLocalizations.of(context)!.unknownProduct,
                              style: AppStyles.text14PxMedium(context).copyWith(
                                color: isDark
                                    ? Colors.white
                                    : AppColors.textPrimary,
                              ),
                            ),
                            4.height,
                            Text(
                              '${item.quantity} ${item.unitName ?? 'Units'} × ${CurrencyFormatter.format(item.unitPrice ?? 0)}',
                              style: AppStyles.text12PxRegular(context)
                                  .copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (hasDiscount) ...[
                            Text(
                              CurrencyFormatter.format(grossPrice),
                              style: AppStyles.text12PxRegular(context)
                                  .copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                            ),
                            2.height,
                          ],
                          Text(
                            CurrencyFormatter.format(item.totalPrice ?? 0),
                            style: AppStyles.text14PxSemiBold(context).copyWith(
                              color: isDark
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (hasDiscount) ...[
                    6.height,
                    Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: Row(
                        children: [
                          Icon(
                            Icons.local_offer_rounded,
                            size: 13,
                            color: AppColors.positiveColor,
                          ),
                          4.width,
                          Text(
                            '${AppLocalizations.of(context)!.overallDiscount.split(' ').last}: -${CurrencyFormatter.format(item.discount!)}',
                            style: AppStyles.text10PxMedium(
                              context,
                            ).copyWith(color: AppColors.positiveColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── Financial Breakdown ───────────────────────────────────────────

  Widget _buildFinancialBreakdown(
    BuildContext context,
    List<TransactionLineItem> lineItems,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final subtotal = lineItems.isNotEmpty
        ? lineItems.fold<double>(
            0,
            (sum, item) => sum + (item.quantity * (item.unitPrice ?? 0)),
          )
        : transaction.totalAmount;

    final itemDiscountsTotal = lineItems.fold<double>(
      0,
      (sum, item) => sum + (item.discount ?? 0),
    );

    final overallDiscount = transaction.discount ?? 0;
    final vat = transaction.vat ?? 0;
    final serviceCharge = transaction.serviceCharge ?? 0;
    final additionalCharge = transaction.additionalCharge ?? 0;

    final hasAnyDetail =
        lineItems.isNotEmpty ||
        overallDiscount > 0 ||
        itemDiscountsTotal > 0 ||
        vat > 0 ||
        serviceCharge > 0 ||
        additionalCharge > 0;

    if (!hasAnyDetail) return const SizedBox.shrink();

    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.calculate_rounded,
                size: 18,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              8.width,
              Text(
                AppLocalizations.of(context)!.financialBreakdown,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          16.height,

          // Subtotal (before any discounts)
          if (lineItems.isNotEmpty) ...[
            _buildAmountRow(
              context,
              '${AppLocalizations.of(context)!.subtotal} (${lineItems.length} ${AppLocalizations.of(context)!.addItem.split(' ').first})',
              CurrencyFormatter.format(subtotal),
            ),
            12.height,
          ],

          // Product-level discounts
          if (itemDiscountsTotal > 0) ...[
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.productDiscounts,
              '-${CurrencyFormatter.format(itemDiscountsTotal)}',
              valueColor: AppColors.positiveColor,
              icon: Icons.local_offer_rounded,
            ),
            12.height,
          ],

          // Overall discount
          if (overallDiscount > 0) ...[
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.overallDiscount,
              '-${CurrencyFormatter.format(overallDiscount)}',
              valueColor: AppColors.positiveColor,
              icon: Icons.discount_rounded,
            ),
            12.height,
          ],

          // VAT / Tax
          if (vat > 0) ...[
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.vatTax,
              '+${CurrencyFormatter.format(vat)}',
              icon: Icons.receipt_rounded,
            ),
            12.height,
          ],

          // Service charge
          if (serviceCharge > 0) ...[
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.serviceCharge,
              '+${CurrencyFormatter.format(serviceCharge)}',
              icon: Icons.room_service_rounded,
            ),
            12.height,
          ],

          // Additional charge
          if (additionalCharge > 0) ...[
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.additionalCharges,
              '+${CurrencyFormatter.format(additionalCharge)}',
              icon: Icons.add_circle_outline_rounded,
            ),
            12.height,
          ],

          // Divider + Grand Total
          Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Divider(
              color: isDark ? AppColors.darkBorder : AppColors.borderLight,
            ),
          ),
          8.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.grandTotal,
                style: AppStyles.text16PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              Text(
                CurrencyFormatter.format(transaction.totalAmount),
                style: AppStyles.text16PxBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),

          // Paid vs Pending
          if ((transaction.paidAmount ?? 0) > 0 &&
              transaction.paidAmount != transaction.totalAmount) ...[
            12.height,
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.paidAmount,
              CurrencyFormatter.format(transaction.paidAmount ?? 0),
              valueColor: AppColors.positiveColor,
            ),
            8.height,
            _buildAmountRow(
              context,
              AppLocalizations.of(context)!.pendingBalance,
              CurrencyFormatter.format(
                transaction.totalAmount - (transaction.paidAmount ?? 0),
              ),
              valueColor: AppColors.negativeColor,
            ),
          ],
        ],
      ),
    );
  }

  // ─── Payment Method Card ───────────────────────────────────────────

  Widget _buildPaymentMethodCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    IconData icon;
    switch (transaction.paymentMode?.toLowerCase()) {
      case 'bank':
        icon = Icons.account_balance_rounded;
        break;
      case 'wallet':
        icon = Icons.account_balance_wallet_rounded;
        break;
      case 'cheque':
        icon = Icons.layers_rounded;
        break;
      default:
        icon = Icons.payments_rounded;
    }

    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryBlue, size: 24),
          ),
          16.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.paymentMethod,
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
                4.height,
                Text(
                  transaction.paymentMethodLabel ??
                      transaction.paymentMode ??
                      'N/A',
                  style: AppStyles.text14PxSemiBold(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Notes Card ────────────────────────────────────────────────────

  Widget _buildNotesCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurface.withValues(alpha: 0.5)
            : AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.notes_rounded,
                size: 18,
                color: AppColors.primaryBlue,
              ),
              8.width,
              Text(
                AppLocalizations.of(context)!.remarks,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          12.height,
          Text(
            transaction.notes!,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Photo Card ────────────────────────────────────────────────────

  Widget _buildPhotoCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 12.h),
          child: Row(
            children: [
              const Icon(
                Icons.photo_camera_rounded,
                size: 18,
                color: AppColors.primaryBlue,
              ),
              8.width,
              Text(
                'Attachment',
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.memory(
            transaction.photo!,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  // ─── Transaction ID Footer ─────────────────────────────────────────

  Widget _buildTransactionIdFooter(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SelectableText(
      'TX ID: ${transaction.id}',
      style: AppStyles.text10PxRegular(context).copyWith(
        color: isDark
            ? AppColors.darkTextSecondary.withValues(alpha: 0.5)
            : AppColors.textSecondary.withValues(alpha: 0.5),
        fontFamily: 'Courier',
      ),
      textAlign: TextAlign.center,
    );
  }

  // ─── Shared Row Helper ─────────────────────────────────────────────

  Widget _buildAmountRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
    IconData? icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 14,
            color:
                valueColor ??
                (isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary),
          ),
          6.width,
        ],
        Expanded(
          child: Text(
            label,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: AppStyles.text14PxSemiBold(context).copyWith(
            color:
                valueColor ?? (isDark ? Colors.white : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  // ─── Delete ────────────────────────────────────────────────────────

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkSurface
            : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.of(context)!.deleteTransaction,
          style: AppStyles.text18PxSemiBold(context),
        ),
        content: Text(
          AppLocalizations.of(context)!.deleteConfirm(transaction.type),
          style: AppStyles.text14PxRegular(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogCtx);
              final cubit = context.read<TransactionCubit>();
              final result = await cubit.deleteTransaction(transaction.id);
              if (result.isRight() && context.mounted) {
                SnackBarUtils.success(
                  context,
                  AppLocalizations.of(
                    context,
                  )!.deletedSuccess(transaction.type),
                );
                context.read<BankCubit>().loadBanks();
                context.read<WalletCubit>().loadWallets();
                context.read<PartyCubit>().loadParties();
                context.read<InventoryCubit>().loadProducts();
                context.router.pop();
              } else if (result.isLeft() && context.mounted) {
                String error = 'Failed to delete transaction';
                result.leftMap(
                  (l) => error = l.when(
                    serverError: (m) => m,
                    noInternet: () => 'No internet connection',
                  ),
                );
                SnackBarUtils.error(context, error);
              }
            },
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: const TextStyle(
                color: AppColors.negativeColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
