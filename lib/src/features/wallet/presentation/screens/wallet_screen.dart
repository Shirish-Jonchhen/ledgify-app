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
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';

import '../../domain/entities/wallet_entity.dart';
import '../cubit/wallet_cubit/wallet_cubit.dart';
import '../cubit/wallet_cubit/wallet_state.dart';

@RoutePage()
class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  @override
  void initState() {
    super.initState();
    context.read<WalletCubit>().loadWallets();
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
          AppLocalizations.of(context)!.wallets,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      body: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          if (state.status == WalletStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == WalletStatus.failure) {
            return Center(
              child: Text(
                state.message ??
                    AppLocalizations.of(context)!.failedLoadWallets,
              ),
            );
          }
          if (state.wallets.isEmpty) {
            return Center(
              child: Text(
                AppLocalizations.of(context)!.noWalletsAvailable,
                style: AppStyles.text14PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
            );
          }
          final cashWallets = state.wallets
              .where((wallet) => wallet.isSystem)
              .toList();
          final otherWallets = state.wallets
              .where((wallet) => !wallet.isSystem)
              .toList();
          final items = <Widget>[];
          if (cashWallets.isNotEmpty) {
            items.add(
              Text(
                AppLocalizations.of(context)!.cashInHand,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            );
            items.addAll(
              cashWallets.map((wallet) => _buildWalletTile(context, wallet)),
            );
          }
          if (otherWallets.isNotEmpty) {
            items.add(
              Text(
                AppLocalizations.of(context)!.wallets,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            );
            items.addAll(
              otherWallets.map((wallet) => _buildWalletTile(context, wallet)),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => items[index],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.router.push(AddWalletRoute()),
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.add, color: AppColors.whiteColor),
      ),
    );
  }

  Widget _buildWalletTile(BuildContext context, WalletEntity wallet) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isNegative = wallet.balance < 0;
    final chipLabel = wallet.isSystem
        ? null
        : (wallet.balance == 0
              ? AppLocalizations.of(context)!.settled
              : (isNegative ? AppLocalizations.of(context)!.toPay : null));
    final chipColor = chipLabel == null
        ? null
        : (wallet.balance == 0
              ? AppColors.secondaryColor
              : AppColors.negativeColor);

    final card = GestureDetector(
      onTap: () => context.router.push(WalletDetailRoute(wallet: wallet)),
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
                    wallet.name,
                    style: AppStyles.text16PxSemiBold(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ),
                if (chipLabel != null && chipColor != null)
                  Chip(
                    backgroundColor: chipColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    label: Text(
                      chipLabel,
                      style: AppStyles.text12PxBold(
                        context,
                      ).copyWith(color: AppColors.whiteColor),
                    ),
                  ),
              ],
            ),
            8.height,
            Text(
              AppLocalizations.of(
                context,
              )!.balanceLabel(CurrencyFormatter.format(wallet.balance)),
              style: AppStyles.text16PxSemiBold(context).copyWith(
                color: isNegative
                    ? AppColors.negativeColor
                    : AppColors.positiveColor,
              ),
            ),
            6.height,
            Text(
              AppLocalizations.of(
                context,
              )!.openingLabel(CurrencyFormatter.format(wallet.openingBalance)),
              style: AppStyles.text14PxRegular(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );

    if (wallet.isSystem) {
      return card;
    }

    return Slidable(
      key: ValueKey(wallet.id),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.5,
        children: [
          SlidableAction(
            onPressed: (_) =>
                context.router.push(AddWalletRoute(wallet: wallet)),
            borderRadius: BorderRadius.circular(12),
            backgroundColor: AppColors.secondaryColor,
            foregroundColor: AppColors.whiteColor,
            icon: Icons.edit,
            label: AppLocalizations.of(context)!.edit,
          ),
          SlidableAction(
            onPressed: (_) => _confirmDelete(context, wallet),
            borderRadius: BorderRadius.circular(12),
            backgroundColor: AppColors.negativeColor,
            foregroundColor: AppColors.whiteColor,
            icon: Icons.delete,
            label: AppLocalizations.of(context)!.delete,
          ),
        ],
      ),
      child: card,
    );
  }

  Future<void> _confirmDelete(BuildContext context, WalletEntity wallet) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.deleteWallet),
        content: Text(
          AppLocalizations.of(context)!.deleteWalletConfirm(wallet.name),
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
    final error = await context.read<WalletCubit>().deleteWallet(wallet.id);
    if (error != null && mounted) {
      SnackBarUtils.error(context, error);
    }
    if (error == null) {
      context.read<DashboardCubit>().loadDashboardData();
    }
  }
}
