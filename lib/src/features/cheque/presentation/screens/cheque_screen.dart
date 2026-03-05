import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/extensions/padding_extension.dart';
import '../../../../core/extensions/space_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../cubit/cheque_cubit.dart';
import '../cubit/cheque_state.dart';
import '../../domain/entities/cheque_entity.dart';
import '../../../bank/domain/entities/bank_entity.dart';
import '../../../bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import '../../../home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import '../../../wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import '../../../home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';

@RoutePage()
class ChequePage extends StatefulWidget {
  const ChequePage({super.key});

  @override
  State<ChequePage> createState() => _ChequePageState();
}

class _ChequePageState extends State<ChequePage> {
  String _selectedType = 'All';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChequeCubit>().loadCheques();
    });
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
        centerTitle: false,
        title: Text(
          AppLocalizations.of(context)!.cheques,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: BlocBuilder<ChequeCubit, ChequeState>(
              builder: (context, state) {
                return state.when(
                  initial: () =>
                      const Center(child: CircularProgressIndicator()),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (cheques) {
                    final filteredCheques = _filterCheques(cheques);
                    if (filteredCheques.isEmpty) {
                      return _buildEmptyState(isDark);
                    }
                    return _buildChequeList(filteredCheques, isDark);
                  },
                  failure: (message) => Center(child: Text(message)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Map<String, String> typeLabels = {
      'All': AppLocalizations.of(context)!.all,
      'Received': AppLocalizations.of(context)!.received,
      'Issued': AppLocalizations.of(context)!.issued,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: typeLabels.entries.map((entry) {
          final isSelected = _selectedType == entry.key;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(entry.value),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _selectedType = entry.key);
                }
              },
              backgroundColor: isDark
                  ? AppColors.darkSurfaceLight
                  : Colors.white,
              selectedColor: AppColors.primaryBlue,
              labelStyle: AppStyles.text12PxMedium(context).copyWith(
                color: isSelected
                    ? Colors.white
                    : (isDark ? Colors.white70 : AppColors.textSecondary),
              ),
              side: BorderSide(
                color: isSelected
                    ? Colors.transparent
                    : (isDark ? AppColors.darkBorder : AppColors.borderLight),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  List<ChequeEntity> _filterCheques(List<ChequeEntity> cheques) {
    if (_selectedType == 'All') return cheques;
    return cheques
        .where((c) => c.chequeType.toLowerCase() == _selectedType.toLowerCase())
        .toList();
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_rounded,
            size: 64,
            color: isDark
                ? AppColors.darkTextSecondary.withOpacity(0.5)
                : AppColors.textSecondary.withOpacity(0.5),
          ),
          16.height,
          Text(
            AppLocalizations.of(context)!.noChequesFound,
            style: AppStyles.text16PxMedium(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChequeList(List<ChequeEntity> cheques, bool isDark) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      physics: const BouncingScrollPhysics(),
      itemCount: cheques.length,
      separatorBuilder: (_, __) => 12.height,
      itemBuilder: (context, index) {
        final cheque = cheques[index];
        final isReceived = cheque.chequeType.toLowerCase() == 'received';

        return Container(
          padding: 16.padAll,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
            borderRadius: BorderRadius.circular(20),
            border: isDark ? null : Border.all(color: AppColors.borderLight),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                cheque.partyName ??
                                    AppLocalizations.of(context)!.unknownParty,
                                style: AppStyles.text14PxSemiBold(context)
                                    .copyWith(
                                      color: isDark
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            8.width,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    (isReceived
                                            ? AppColors.positiveColor
                                            : AppColors.negativeColor)
                                        .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                cheque.transactionType,
                                style: AppStyles.text10PxMedium(context)
                                    .copyWith(
                                      color: isReceived
                                          ? AppColors.positiveColor
                                          : AppColors.negativeColor,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        4.height,
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.chequeNo(cheque.chequeNumber),
                          style: AppStyles.text12PxRegular(context).copyWith(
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
                      Text(
                        'Rs. ${CurrencyFormatter.format(cheque.amount, withDecimals: true)}',
                        style: AppStyles.text16PxBold(context).copyWith(
                          color: isReceived
                              ? AppColors.positiveColor
                              : AppColors.negativeColor,
                        ),
                      ),
                      4.height,
                      _buildStatusBadge(cheque.status, isDark),
                    ],
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoTile(
                    context,
                    label: AppLocalizations.of(context)!.date,
                    value: cheque.issueDate.split(' ').first,
                    icon: Icons.calendar_today_outlined,
                    isDark: isDark,
                  ),
                  _infoTile(
                    context,
                    label: isReceived
                        ? AppLocalizations.of(context)!.toBank
                        : AppLocalizations.of(context)!.fromBank,
                    value:
                        cheque.bankName ??
                        AppLocalizations.of(context)!.notLinked,
                    icon: Icons.account_balance_outlined,
                    isDark: isDark,
                    crossAxisAlignment: CrossAxisAlignment.end,
                  ),
                ],
              ),
              _buildChequeActions(cheque, isDark),
            ],
          ),
        );
      },
    );
  }

  String _getLocalizedStatus(BuildContext context, String status) {
    final l10n = AppLocalizations.of(context)!;
    switch (status.toLowerCase()) {
      case 'issued':
        return l10n.issued;
      case 'received':
        return l10n.received;
      case 'cleared':
        return l10n.cleared;
      case 'deposited':
        return l10n.deposited;
      case 'bounced':
        return l10n.bounced;
      case 'cancelled':
        return l10n.cancelled;
      default:
        return status;
    }
  }

  Widget _buildStatusBadge(String status, bool isDark) {
    Color color;
    switch (status.toLowerCase()) {
      case 'issued':
      case 'received':
        color = AppColors.primaryBlue;
        break;
      case 'cleared':
      case 'deposited':
        color = AppColors.positiveColor;
        break;
      case 'bounced':
      case 'cancelled':
        color = AppColors.negativeColor;
        break;
      default:
        color = AppColors.warningColor;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        _getLocalizedStatus(context, status),
        style: AppStyles.text10PxSemiBold(context).copyWith(color: color),
      ),
    );
  }

  Widget _infoTile(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required bool isDark,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 12,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
            4.width,
            Text(
              label,
              style: AppStyles.text10PxMedium(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
        2.height,
        Text(
          value,
          style: AppStyles.text12PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white70 : AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildChequeActions(ChequeEntity cheque, bool isDark) {
    if (cheque.status.toLowerCase() != 'issued' &&
        cheque.status.toLowerCase() != 'received' &&
        cheque.status.toLowerCase() != 'pending' &&
        cheque.status.toLowerCase() != 'draft') {
      return const SizedBox.shrink(); // Hide actions if cleared/bounced
    }

    final isReceived = cheque.chequeType.toLowerCase() == 'received';

    return Column(
      children: [
        const Divider(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (isReceived) ...[
              TextButton.icon(
                onPressed: () => _handleDeposit(cheque),
                icon: const Icon(Icons.account_balance, size: 16),
                label: Text(AppLocalizations.of(context)!.deposit),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryBlue,
                  textStyle: AppStyles.text12PxMedium(context),
                ),
              ),
              8.width,
              TextButton.icon(
                onPressed: () => _processAction(cheque, 'cash'),
                icon: const Icon(Icons.money, size: 16),
                label: Text(AppLocalizations.of(context)!.cashOut),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.positiveColor,
                  textStyle: AppStyles.text12PxMedium(context),
                ),
              ),
            ] else ...[
              TextButton.icon(
                onPressed: () => _processAction(cheque, 'withdraw'),
                icon: const Icon(Icons.check_circle_outline, size: 16),
                label: Text(AppLocalizations.of(context)!.withdrawClear),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryBlue,
                  textStyle: AppStyles.text12PxMedium(context),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Future<void> _handleDeposit(ChequeEntity cheque) async {
    final banks = context.read<BankCubit>().state.banks;
    if (banks.isEmpty) {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(context)!.noBanksDeposit,
      );
      return;
    }

    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final selectedBank = await showModalBottomSheet<BankEntity>(
      context: context,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.selectBankDeposit,
                      style: AppStyles.text16PxBold(context),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: banks.length,
                  itemBuilder: (context, index) {
                    final bank = banks[index];
                    return ListTile(
                      leading: Icon(
                        Icons.account_balance,
                        color: AppColors.primaryBlue,
                      ),
                      title: Text(bank.name),
                      subtitle: Text(
                        '${AppLocalizations.of(context)!.balance}: Rs. ${CurrencyFormatter.format(bank.balance)}',
                      ),
                      onTap: () => Navigator.pop(context, bank),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (selectedBank != null) {
      _processAction(cheque, 'deposit', destinationBankId: selectedBank.id);
    }
  }

  void _processAction(
    ChequeEntity cheque,
    String action, {
    String? destinationBankId,
  }) async {
    final success = await context.read<ChequeCubit>().processCheque(
      cheque.id,
      action: action,
      destinationBankId: destinationBankId,
    );

    if (success && mounted) {
      if (action == 'deposit') {
        SnackBarUtils.success(
          context,
          AppLocalizations.of(context)!.chequeDepositSuccess,
        );
      } else if (action == 'cash') {
        SnackBarUtils.success(
          context,
          AppLocalizations.of(context)!.chequeCashOutSuccess,
        );
      } else if (action == 'withdraw' || action == 'clear') {
        SnackBarUtils.success(
          context,
          AppLocalizations.of(context)!.chequeClearSuccess,
        );
      }

      // Sync other affected modules
      context.read<DashboardCubit>().loadDashboardData();
      context.read<BankCubit>().loadBanks();
      context.read<WalletCubit>().loadWallets();
      context.read<TransactionCubit>().loadTransactions();
    }
  }
}
