import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/home/transactions/domain/repositories/transaction_repository.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/core/di/injection.dart';

@RoutePage()
class InternalTransferPage extends StatefulWidget {
  const InternalTransferPage({super.key});

  @override
  State<InternalTransferPage> createState() => _InternalTransferPageState();
}

enum AccountType { bank, wallet, cash }

class _AccountSelection {
  final String id;
  final String name;
  final AccountType type;

  _AccountSelection({required this.id, required this.name, required this.type});
}

class _InternalTransferPageState extends State<InternalTransferPage> {
  final _amountController = TextEditingController();
  final _serviceChargeController = TextEditingController();
  final _remarksController = TextEditingController();

  _AccountSelection? _sourceAccount;
  _AccountSelection? _destAccount;

  final _amountFocusNode = FocusNode();
  final _serviceChargeFocusNode = FocusNode();
  final _remarksFocusNode = FocusNode();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BankCubit>().loadBanks();
      context.read<WalletCubit>().loadWallets();
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _serviceChargeController.dispose();
    _remarksController.dispose();
    _amountFocusNode.dispose();
    _serviceChargeFocusNode.dispose();
    _remarksFocusNode.dispose();
    super.dispose();
  }

  List<_AccountSelection> get _availableAccounts {
    final banks = context.read<BankCubit>().state.banks;
    final wallets = context.read<WalletCubit>().state.wallets;

    final List<_AccountSelection> accounts = [];

    for (final bank in banks) {
      accounts.add(
        _AccountSelection(
          id: bank.id,
          name: '${bank.name} (Bank)',
          type: AccountType.bank,
        ),
      );
    }

    for (final wallet in wallets) {
      final isCash = wallet.isSystem;
      accounts.add(
        _AccountSelection(
          id: wallet.id,
          name: isCash ? 'Cash' : '${wallet.name} (Wallet)',
          type: isCash ? AccountType.cash : AccountType.wallet,
        ),
      );
    }

    return accounts;
  }

  Future<void> _saveTransfer() async {
    if (_sourceAccount == null || _destAccount == null) {
      SnackBarUtils.warning(
        context,
        'Please select both source and destination accounts',
      );
      return;
    }

    if (_sourceAccount!.id == _destAccount!.id &&
        _sourceAccount!.type == _destAccount!.type) {
      SnackBarUtils.warning(
        context,
        'Source and destination accounts cannot be the same',
      );
      return;
    }

    final amount = double.tryParse(_amountController.text.trim()) ?? 0;
    if (amount <= 0) {
      SnackBarUtils.error(context, 'Please enter a valid amount');
      return;
    }

    final serviceCharge =
        double.tryParse(_serviceChargeController.text.trim()) ?? 0;

    // Validate source account has sufficient balance
    final totalDeduction = amount + serviceCharge;
    double sourceBalance = 0;
    String sourceName = _sourceAccount!.name;

    if (_sourceAccount!.type == AccountType.bank) {
      final banks = context.read<BankCubit>().state.banks;
      final bank = banks.firstWhere(
        (b) => b.id == _sourceAccount!.id,
        orElse: () => banks.first,
      );
      sourceBalance = bank.balance;
    } else {
      // wallet or cash
      final wallets = context.read<WalletCubit>().state.wallets;
      final wallet = wallets.firstWhere(
        (w) => w.id == _sourceAccount!.id,
        orElse: () => wallets.first,
      );
      sourceBalance = wallet.balance;
    }

    if (sourceBalance < totalDeduction) {
      SnackBarUtils.warning(
        context,
        'Insufficient balance in $sourceName. Available: Rs. ${CurrencyFormatter.format(sourceBalance)}',
      );
      return;
    }

    setState(() => _isSaving = true);

    final repository = getIt<TransactionRepository>();

    // For the repository, we treat 'cash' as 'wallet' because it's stored in the wallets table
    final fromType = _sourceAccount!.type == AccountType.bank
        ? 'bank'
        : 'wallet';
    final toType = _destAccount!.type == AccountType.bank ? 'bank' : 'wallet';

    final result = await repository.createInternalTransfer(
      amount: amount,
      serviceCharge: serviceCharge,
      fromAccountId: _sourceAccount!.id,
      toAccountId: _destAccount!.id,
      fromType: fromType,
      toType: toType,
      remarks: _remarksController.text.trim().isNotEmpty
          ? _remarksController.text.trim()
          : null,
    );

    setState(() => _isSaving = false);

    result.fold(
      (error) {
        SnackBarUtils.error(context, 'Transfer failed: ${error.toString()}');
      },
      (_) {
        if (mounted) {
          context.read<DashboardCubit>().loadDashboardData();
          context.read<TransactionCubit>().loadTransactions();
          context.read<PartyCubit>().loadParties();
          context.read<WalletCubit>().loadWallets();
          context.read<BankCubit>().loadBanks();

          SnackBarUtils.success(context, 'Transfer successful');
          Navigator.of(context).pop();
        }
      },
    );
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
          'Internal Transfer',
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : AppColors.textPrimary,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionLabel(context, 'From Account'),
              8.height,
              _buildAccountPicker(
                selected: _sourceAccount,
                onSelected: (acc) => setState(() => _sourceAccount = acc),
                placeholder: 'Select Source Account',
              ),
              20.height,
              _buildSectionLabel(context, 'To Account'),
              8.height,
              _buildAccountPicker(
                selected: _destAccount,
                onSelected: (acc) => setState(() => _destAccount = acc),
                placeholder: 'Select Destination Account',
              ),
              24.height,
              _buildSectionLabel(context, 'Amount'),
              8.height,
              AppTextField(
                controller: _amountController,
                focusNode: _amountFocusNode,
                isFocused: _amountFocusNode.hasFocus,
                hintText: 'Enter Transfer Amount',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              24.height,
              _buildSectionLabel(context, 'Service Charge (Optional)'),
              8.height,
              AppTextField(
                controller: _serviceChargeController,
                focusNode: _serviceChargeFocusNode,
                isFocused: _serviceChargeFocusNode.hasFocus,
                hintText: 'Enter Fee (Deducted from Sender)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              24.height,
              AppLabelledTextField(
                label: 'Remarks (Optional)',
                child: AppTextField(
                  controller: _remarksController,
                  focusNode: _remarksFocusNode,
                  isFocused: _remarksFocusNode.hasFocus,
                  hintText: 'Add notes...',
                  maxLines: 3,
                ),
              ),
              40.height,
              AppButton(
                title: 'Confirm Transfer',
                onPressed: _isSaving ? null : _saveTransfer,
                isLoading: _isSaving,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(BuildContext context, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      label,
      style: AppStyles.text14PxSemiBold(
        context,
      ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
    );
  }

  Widget _buildAccountPicker({
    required _AccountSelection? selected,
    required Function(_AccountSelection) onSelected,
    required String placeholder,
  }) {
    return AppTextField(
      focusNode: FocusNode(),
      isFocused: false,
      controller: TextEditingController(text: selected?.name ?? ''),
      hintText: placeholder,
      enabled: false,
      suffixIconData: Icons.arrow_drop_down,
      onTap: () => _showAccountModal(onSelected),
    );
  }

  void _showAccountModal(Function(_AccountSelection) onSelected) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              8.height,
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              16.height,
              Text(
                'Select Account',
                style: AppStyles.text18PxSemiBold(context),
              ),
              16.height,
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _availableAccounts.length,
                  itemBuilder: (context, index) {
                    final acc = _availableAccounts[index];
                    return ListTile(
                      title: Text(acc.name),
                      leading: Icon(
                        acc.type == AccountType.bank
                            ? Icons.account_balance_rounded
                            : acc.type == AccountType.cash
                            ? Icons.payments_rounded
                            : Icons.account_balance_wallet_rounded,
                        color: AppColors.primaryBlue,
                      ),
                      onTap: () {
                        onSelected(acc);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
