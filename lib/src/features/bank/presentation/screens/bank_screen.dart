import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/bank/domain/entities/bank_entity.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_state.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';

@RoutePage()
class BankPage extends StatefulWidget {
  const BankPage({super.key});

  @override
  State<BankPage> createState() => _BankPageState();
}

class _BankPageState extends State<BankPage> {
  @override
  void initState() {
    super.initState();
    context.read<BankCubit>().loadBanks();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : AppColors.textPrimary,
        ),
        title: Text(
          AppLocalizations.of(context)!.banks,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      body: BlocBuilder<BankCubit, BankState>(
        builder: (context, state) {
          if (state.status == BankStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == BankStatus.failure) {
            return Center(
              child: Text(
                state.message ?? AppLocalizations.of(context)!.failedLoadBanks,
              ),
            );
          }

          final banks = state.banks;
          if (banks.isEmpty) {
            return Center(
              child: Text(
                AppLocalizations.of(context)!.noBanksAvailable,
                style: AppStyles.text14PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            itemCount: banks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final bank = banks[index];
              return _buildBankTile(context, bank);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.router.push(AddBankRoute()),
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.add, color: AppColors.whiteColor),
      ),
    );
  }

  Widget _buildBankTile(BuildContext context, BankEntity bank) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final statusLabel = bank.balance == 0
        ? AppLocalizations.of(context)!.settled
        : bank.balance < 0
        ? AppLocalizations.of(context)!.toPay
        : null;
    final statusColor = bank.balance == 0
        ? AppColors.secondaryColor
        : bank.balance < 0
        ? AppColors.negativeColor
        : AppColors.positiveColor;
    final showChip = statusLabel != null;

    return Slidable(
      key: ValueKey(bank.id),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.5,
        children: [
          SlidableAction(
            onPressed: (_) async =>
                context.router.push(AddBankRoute(bank: bank)),
            borderRadius: BorderRadius.circular(12),
            backgroundColor: AppColors.secondaryColor,
            foregroundColor: AppColors.whiteColor,
            icon: Icons.edit,
            label: AppLocalizations.of(context)!.edit,
          ),
          SlidableAction(
            onPressed: (_) async => _confirmDelete(context, bank),
            borderRadius: BorderRadius.circular(12),
            backgroundColor: AppColors.negativeColor,
            foregroundColor: AppColors.whiteColor,
            icon: Icons.delete,
            label: AppLocalizations.of(context)!.delete,
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () => context.router.push(BankDetailRoute(bank: bank)),
        child: Container(
          width: double.infinity,
          padding: 16.padAll,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.borderLight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      bank.shortName?.isNotEmpty == true
                          ? bank.shortName!
                          : bank.name,
                      style: AppStyles.text16PxSemiBold(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (showChip)
                    Chip(
                      backgroundColor: statusColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      label: Text(
                        statusLabel,
                        style: AppStyles.text12PxBold(
                          context,
                        ).copyWith(color: AppColors.whiteColor),
                      ),
                    ),
                ],
              ),
              6.height,
              Text(
                bank.accountName ??
                    AppLocalizations.of(context)!.accountNameNotSet,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              4.height,
              Text(
                bank.accountNumber ??
                    AppLocalizations.of(context)!.accountNumberNotSet,
                style: AppStyles.text14PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
              8.height,
              Text(
                AppLocalizations.of(
                  context,
                )!.balanceLabel(CurrencyFormatter.format(bank.balance)),
                style: AppStyles.text16PxBold(
                  context,
                ).copyWith(color: AppColors.positiveColor),
              ),
              6.height,
              Text(
                AppLocalizations.of(
                  context,
                )!.openingLabel(CurrencyFormatter.format(bank.openingBalance)),
                style: AppStyles.text14PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, BankEntity bank) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.deleteBank),
        content: Text(
          AppLocalizations.of(context)!.deleteBankConfirm(bank.name),
        ),
        actions: [
          TextButton(
            onPressed: () => context.router.pop(false),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () => context.router.pop(true),
            child: Text(AppLocalizations.of(context)!.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final error = await context.read<BankCubit>().deleteBank(bank.id);
    if (error != null) {
      SnackBarUtils.error(context, error);
      return;
    }

    context.read<DashboardCubit>().loadDashboardData();
    SnackBarUtils.success(
      context,
      AppLocalizations.of(context)!.deletedSuccess(bank.name),
    );
  }
}
