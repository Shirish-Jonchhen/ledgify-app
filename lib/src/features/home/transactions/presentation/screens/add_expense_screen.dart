import 'package:ledgify/src/app/presentation/widgets/app_date_picker.dart';
import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:collection/collection.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/features/bank/domain/entities/bank_entity.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/wallet/domain/entities/wallet_entity.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/databse_repositories/sync_logger.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/expense_category_entity.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/expense_category_cubit/expense_category_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/expense_category_cubit/expense_category_state.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_state.dart';

import 'package:uuid/uuid.dart';
import 'package:ledgify/src/app/presentation/widgets/app_image_picker.dart';
import 'dart:typed_data';
import 'package:ledgify/src/core/services/local_notification_service.dart';

@RoutePage()
class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

enum PaymentMode { cash, bank, wallet, cheque }

class _AddExpensePageState extends State<AddExpensePage> {
  ExpenseCategoryEntity? _selectedCategory;
  PartyEntity? _selectedParty;
  PaymentMode _selectedMode = PaymentMode.cash;
  final _amountController = TextEditingController();
  final _remarksController = TextEditingController();
  final _dateController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  DateTime? _selectedChequeIssueDate;
  DateTime? _selectedChequeDueDate;

  // Bank/Wallet fields
  String? _selectedBankId;
  String? _selectedWalletId;

  // Tax and Discount
  bool _applyVat = false;
  final _overallDiscountAmountController = TextEditingController();
  final _overallDiscountPercentController = TextEditingController();
  final _overallTaxController = TextEditingController();

  // Cheque Fields
  final _chequeNumberController = TextEditingController();
  final _chequeIssueDateController = TextEditingController();
  final _chequeDueDateController = TextEditingController();
  String? _selectedChequeBankId;

  // Focus Nodes
  final _amountFocusNode = FocusNode();
  final _remarksFocusNode = FocusNode();
  final _categoryFocusNode = FocusNode();
  final _accountFocusNode = FocusNode();
  final _dateFocusNode = FocusNode();
  final _discountAmountFocusNode = FocusNode();
  final _discountPercentFocusNode = FocusNode();
  final _taxFocusNode = FocusNode();
  final _chequeNumberFocusNode = FocusNode();
  final _chequeIssueDateFocusNode = FocusNode();
  final _chequeDueDateFocusNode = FocusNode();
  final _partyFocusNode = FocusNode();

  bool _amountFocused = false;
  bool _remarksFocused = false;
  bool _categoryFocused = false;
  bool _accountFocused = false;
  bool _dateFocused = false;
  bool _discountAmountFocused = false;
  bool _discountPercentFocused = false;
  bool _taxFocused = false;
  bool _chequeNumberFocused = false;
  bool _chequeIssueDateFocused = false;
  bool _chequeDueDateFocused = false;
  bool _partyFocused = false;
  bool _partyError = false;
  Uint8List? _selectedImageBytes;

  List<BankEntity> get _availableBanks => context.read<BankCubit>().state.banks;

  List<WalletEntity> get _availableWallets {
    final state = context.read<WalletCubit>().state;
    return state.wallets.where((wallet) => !wallet.isSystem).toList();
  }

  @override
  void initState() {
    super.initState();
    _dateController.text = DateHelper.format(context, _selectedDate);
    _setupFocusNodes();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpenseCategoryCubit>().loadCategories();
      context.read<PartyCubit>().loadParties();
      context.read<BankCubit>().loadBanks();
      context.read<WalletCubit>().loadWallets();
    });
    _overallDiscountAmountController.addListener(
      _onOverallDiscountAmountChanged,
    );
    _overallDiscountPercentController.addListener(
      _onOverallDiscountPercentChanged,
    );
  }

  void _setupFocusNodes() {
    _amountFocusNode.addListener(
      () => setState(() => _amountFocused = _amountFocusNode.hasFocus),
    );
    _remarksFocusNode.addListener(
      () => setState(() => _remarksFocused = _remarksFocusNode.hasFocus),
    );
    _categoryFocusNode.addListener(
      () => setState(() => _categoryFocused = _categoryFocusNode.hasFocus),
    );
    _accountFocusNode.addListener(
      () => setState(() => _accountFocused = _accountFocusNode.hasFocus),
    );
    _dateFocusNode.addListener(
      () => setState(() => _dateFocused = _dateFocusNode.hasFocus),
    );
    _discountAmountFocusNode.addListener(
      () => setState(
        () => _discountAmountFocused = _discountAmountFocusNode.hasFocus,
      ),
    );
    _discountPercentFocusNode.addListener(
      () => setState(
        () => _discountPercentFocused = _discountPercentFocusNode.hasFocus,
      ),
    );
    _taxFocusNode.addListener(
      () => setState(() => _taxFocused = _taxFocusNode.hasFocus),
    );
    _chequeNumberFocusNode.addListener(
      () => setState(
        () => _chequeNumberFocused = _chequeNumberFocusNode.hasFocus,
      ),
    );
    _chequeIssueDateFocusNode.addListener(
      () => setState(
        () => _chequeIssueDateFocused = _chequeIssueDateFocusNode.hasFocus,
      ),
    );
    _chequeDueDateFocusNode.addListener(
      () => setState(
        () => _chequeDueDateFocused = _chequeDueDateFocusNode.hasFocus,
      ),
    );
    _partyFocusNode.addListener(
      () => setState(() => _partyFocused = _partyFocusNode.hasFocus),
    );
  }

  double get _subtotal => double.tryParse(_amountController.text) ?? 0;

  double get _overallDiscount {
    return double.tryParse(_overallDiscountAmountController.text) ?? 0;
  }

  double get _overallTax {
    if (_applyVat) {
      return (_subtotal - _overallDiscount) * 0.13;
    }
    return double.tryParse(_overallTaxController.text) ?? 0;
  }

  double get _grandTotal => _subtotal - _overallDiscount + _overallTax;

  void _toggleVat(bool? value) {
    setState(() {
      _applyVat = value ?? false;
      if (_applyVat) {
        _overallTaxController.clear();
      }
    });
  }

  void _onOverallDiscountAmountChanged() {
    _overallDiscountPercentController.clear();
    setState(() {});
  }

  void _onOverallDiscountPercentChanged() {
    final percent =
        double.tryParse(_overallDiscountPercentController.text) ?? 0;
    if (percent > 0) {
      final amount = (_subtotal * percent) / 100;
      _overallDiscountAmountController.text = amount.toStringAsFixed(2);
    } else {
      _overallDiscountAmountController.clear();
    }
    setState(() {});
  }

  @override
  void dispose() {
    _amountController.dispose();
    _remarksController.dispose();
    _dateController.dispose();
    _amountFocusNode.dispose();
    _remarksFocusNode.dispose();
    _categoryFocusNode.dispose();
    _accountFocusNode.dispose();
    _dateFocusNode.dispose();
    _overallDiscountAmountController.removeListener(
      _onOverallDiscountAmountChanged,
    );
    _overallDiscountPercentController.removeListener(
      _onOverallDiscountPercentChanged,
    );
    _overallDiscountAmountController.dispose();
    _overallDiscountPercentController.dispose();
    _overallTaxController.dispose();
    _discountAmountFocusNode.dispose();
    _discountPercentFocusNode.dispose();
    _taxFocusNode.dispose();
    _chequeNumberController.dispose();
    _chequeIssueDateController.dispose();
    _chequeDueDateController.dispose();
    _chequeNumberFocusNode.dispose();
    _chequeIssueDateFocusNode.dispose();
    _chequeDueDateFocusNode.dispose();
    _partyFocusNode.dispose();
    super.dispose();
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
          AppLocalizations.of(context)!.addExpense,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : AppColors.textPrimary,
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ExpenseCategoryCubit, ExpenseCategoryState>(
            listener: (context, state) {},
          ),
          BlocListener<PartyCubit, PartyState>(listener: (context, state) {}),
        ],
        child: BlocBuilder<ExpenseCategoryCubit, ExpenseCategoryState>(
          builder: (context, categoryState) {
            return BlocBuilder<PartyCubit, PartyState>(
              builder: (context, partyState) {
                final List<ExpenseCategoryEntity> categories =
                    categoryState is ExpenseCategoryStateSuccess
                    ? categoryState.categories
                    : [];
                final List<PartyEntity> parties =
                    partyState is PartyStateSuccess
                    ? partyState.parties.where((p) => !p.isSystem).toList()
                    : [];

                return SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildSectionLabel(
                          context,
                          AppLocalizations.of(context)!.date,
                        ),
                        8.height,
                        AppTextField(
                          focusNode: _dateFocusNode,
                          isFocused: _dateFocused,
                          hintText:
                              AppLocalizations.of(
                                context,
                              )!.selectLanguage.split(' ').first +
                              ' ' +
                              AppLocalizations.of(context)!.date,
                          controller: _dateController,
                          enabled: false,
                          suffixIconData: Icons.calendar_today_rounded,
                          onTap: () => _pickDate(_dateController),
                        ),
                        20.height,

                        _buildSectionLabel(
                          context,
                          AppLocalizations.of(
                            context,
                          )!.partyCustomer.split(' / ').first,
                        ),
                        8.height,
                        _buildPartySelector(parties),
                        20.height,

                        _buildSectionLabel(
                          context,
                          AppLocalizations.of(
                            context,
                          )!.expenseCategory.split(' ').first,
                        ),
                        8.height,
                        _buildCategorySelector(categories),
                        20.height,

                        _buildSectionLabel(
                          context,
                          AppLocalizations.of(context)!.amount,
                        ),
                        8.height,
                        AppTextField(
                          focusNode: _amountFocusNode,
                          isFocused: _amountFocused,
                          hintText: AppLocalizations.of(context)!.amount,
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                        20.height,

                        _buildDiscountTaxFields(),
                        20.height,

                        _buildSummaryCard(),
                        20.height,

                        _buildSectionLabel(
                          context,
                          AppLocalizations.of(context)!.paymentMode,
                        ),
                        8.height,
                        _buildPaymentChips(),

                        _buildChequeFields(),

                        _buildAccountSelector(),

                        24.height,
                        AppLabelledTextField(
                          label: AppLocalizations.of(context)!.remarksOptional,
                          child: AppTextField(
                            focusNode: _remarksFocusNode,
                            isFocused: _remarksFocused,
                            hintText: AppLocalizations.of(
                              context,
                            )!.addRemarksHint,
                            controller: _remarksController,
                            maxLines: 2,
                          ),
                        ),

                        24.height,
                        AppImagePicker(
                          onImagePicked: (bytes) {
                            setState(() {
                              _selectedImageBytes = bytes;
                            });
                          },
                        ),
                        24.height,
                        AppButton(
                          title: AppLocalizations.of(context)!.saveExpense,
                          onPressed: _saveExpense,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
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

  Widget _buildCategorySelector(List<ExpenseCategoryEntity> categories) {
    final label =
        _selectedCategory?.name ??
        AppLocalizations.of(context)!.selectLanguage.split(' ').first +
            ' ' +
            AppLocalizations.of(
              context,
            )!.expenseCategory.split(' ').first.toLowerCase();
    return AppTextField(
      focusNode: _categoryFocusNode,
      isFocused: _categoryFocused,
      hintText: AppLocalizations.of(context)!.expenseCategory.split(' ').first,
      controller: TextEditingController(text: label),
      enabled: false,
      suffixIconData: Icons.arrow_drop_down,
      onTap: () => _showCategoryPicker(categories),
    );
  }

  Widget _buildPartySelector(List<PartyEntity> parties) {
    final label =
        _selectedParty?.name ?? AppLocalizations.of(context)!.selectParty;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          focusNode: _partyFocusNode,
          isFocused: _partyFocused,
          hintText: AppLocalizations.of(
            context,
          )!.partyCustomer.split(' / ').first,
          controller: TextEditingController(text: label),
          enabled: false,
          suffixIconData: Icons.arrow_drop_down,
          onTap: () => _showPartyPicker(parties),
          isRequired: true,
        ),
        if (_partyError) ...[
          6.height,
          Text(
            AppLocalizations.of(context)!.required,
            style: AppStyles.text12PxRegular(context).copyWith(
              color: isDark ? AppColors.negativeColor : AppColors.negativeColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPaymentChips() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final items = PaymentMode.values.map((mode) {
      final label = _paymentModeLabel(mode);
      final isSelected = _selectedMode == mode;
      return Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: ChoiceChip(
          label: Text(label),
          selected: isSelected,
          onSelected: (_) => _onPaymentModeChanged(mode),
          selectedColor: AppColors.primaryColor,
          backgroundColor: isDark
              ? AppColors.darkSurfaceLight
              : AppColors.whiteColor,
          side: isDark
              ? BorderSide.none
              : BorderSide(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.borderLight,
                ),
          labelStyle: AppStyles.text14PxMedium(context).copyWith(
            color: isSelected
                ? Colors.white
                : (isDark ? Colors.white : AppColors.textPrimary),
          ),
        ),
      );
    }).toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: items),
    );
  }

  String _paymentModeLabel(PaymentMode mode) {
    final l10n = AppLocalizations.of(context)!;
    switch (mode) {
      case PaymentMode.cash:
        return l10n.cash;
      case PaymentMode.bank:
        return l10n.bank;
      case PaymentMode.wallet:
        return l10n.wallet;
      case PaymentMode.cheque:
        return l10n.cheque;
    }
  }

  void _onPaymentModeChanged(PaymentMode mode) {
    setState(() {
      _selectedMode = mode;
      if (mode != PaymentMode.bank) _selectedBankId = null;
      if (mode != PaymentMode.wallet) _selectedWalletId = null;
      if (mode != PaymentMode.cheque) {
        _selectedChequeBankId = null;
        _chequeNumberController.clear();
        _chequeIssueDateController.clear();
        _chequeDueDateController.clear();
        _selectedChequeIssueDate = null;
        _selectedChequeDueDate = null;
      } else if (_selectedChequeIssueDate == null) {
        _selectedChequeIssueDate = DateTime.now();
        _chequeIssueDateController.text = DateHelper.format(
          context,
          _selectedChequeIssueDate!,
        );
      }
    });
  }

  Widget _buildChequeFields() {
    if (_selectedMode != PaymentMode.cheque) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        16.height,
        AppTextField(
          focusNode: _chequeNumberFocusNode,
          isFocused: _chequeNumberFocused,
          hintText: AppLocalizations.of(context)!.chequeNumber,
          controller: _chequeNumberController,
        ),
        12.height,
        AppTextField(
          focusNode: _chequeIssueDateFocusNode,
          isFocused: _chequeIssueDateFocused,
          hintText: AppLocalizations.of(context)!.issueDate,
          controller: _chequeIssueDateController,
          enabled: false,
          suffixIconData: Icons.calendar_today_rounded,
          onTap: () => _pickDate(_chequeIssueDateController),
        ),
        12.height,
        AppTextField(
          focusNode: _chequeDueDateFocusNode,
          isFocused: _chequeDueDateFocused,
          hintText: AppLocalizations.of(context)!.dueDate,
          controller: _chequeDueDateController,
          enabled: false,
          suffixIconData: Icons.calendar_today_rounded,
          onTap: () => _pickDate(_chequeDueDateController),
        ),
      ],
    );
  }

  Widget _buildDiscountTaxFields() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AppLabelledTextField(
                label: AppLocalizations.of(context)!.discountAmt,
                child: AppTextField(
                  focusNode: _discountAmountFocusNode,
                  isFocused: _discountAmountFocused,
                  hintText: '0',
                  controller: _overallDiscountAmountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) {
                    // Listener handles state update
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppLabelledTextField(
                label: AppLocalizations.of(context)!.discountPercent,
                child: AppTextField(
                  focusNode: _discountPercentFocusNode,
                  isFocused: _discountPercentFocused,
                  hintText: '0',
                  controller: _overallDiscountPercentController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) {
                    // Listener handles state update
                  },
                ),
              ),
            ),
          ],
        ),
        12.height,
        CheckboxListTile(
          value: _applyVat,
          onChanged: _toggleVat,
          contentPadding: EdgeInsets.zero,
          title: Text(AppLocalizations.of(context)!.applyVat),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        if (!_applyVat)
          Row(
            children: [
              Expanded(
                child: AppLabelledTextField(
                  label: AppLocalizations.of(context)!.appliedTax,
                  child: AppTextField(
                    focusNode: _taxFocusNode,
                    isFocused: _taxFocused,
                    hintText: '0',
                    controller: _overallTaxController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ),
            ],
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.autoTax(
                    CurrencyFormatter.format(_overallTax, withDecimals: true),
                  ),
                  style: AppStyles.text12PxRegular(
                    context,
                  ).copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildSummaryCard() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceLight : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : Colors.transparent,
        ),
      ),
      child: Column(
        children: [
          _buildSummaryRow(AppLocalizations.of(context)!.subtotal, _subtotal),
          4.height,
          _buildSummaryRow(
            AppLocalizations.of(context)!.overallDiscount,
            -_overallDiscount,
            isNegative: true,
          ),
          4.height,
          _buildSummaryRow(AppLocalizations.of(context)!.vatTax, _overallTax),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.grandTotal,
                style: AppStyles.text16PxBold(context).textColor,
              ),
              Text(
                'Rs. ${CurrencyFormatter.format(_grandTotal, withDecimals: true)}',
                style: AppStyles.text16PxBold(
                  context,
                ).copyWith(color: AppColors.primaryColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    double amount, {
    bool isNegative = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppStyles.text14PxRegular(
            context,
          ).copyWith(color: AppColors.textSecondary),
        ),
        Text(
          'Rs. ${CurrencyFormatter.format(amount, withDecimals: true)}',
          style: AppStyles.text14PxMedium(
            context,
          ).copyWith(color: isNegative ? AppColors.negativeColor : null),
        ),
      ],
    );
  }

  Widget _buildAccountSelector() {
    switch (_selectedMode) {
      case PaymentMode.bank:
        return _buildAccountField(
          label: AppLocalizations.of(context)!.payingBank,
          value: _selectedBankId,
          placeholder: AppLocalizations.of(context)!.selectBank,
          onTap: _showBankPicker,
          displayValue: _bankLabel(_selectedBankId),
        );
      case PaymentMode.wallet:
        return _buildAccountField(
          label: AppLocalizations.of(context)!.payingWallet,
          value: _selectedWalletId,
          placeholder: AppLocalizations.of(context)!.selectWallet,
          onTap: _showWalletPicker,
          displayValue: _walletLabel(_selectedWalletId),
        );
      case PaymentMode.cheque:
        return _buildAccountField(
          label: AppLocalizations.of(context)!.issuedFromBank,
          value: _selectedChequeBankId,
          placeholder: AppLocalizations.of(context)!.selectBank,
          onTap: _showChequeBankPicker,
          displayValue: _bankLabel(_selectedChequeBankId),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Future<void> _showChequeBankPicker() async {
    if (_availableBanks.isEmpty) {
      SnackBarUtils.error(context, AppLocalizations.of(context)!.noBanks);
      return;
    }
    final selected = await _showEntityPicker<BankEntity>(
      items: _availableBanks,
      query: '',
      labelSelector: (bank) => bank.name,
      subtitleSelector: (bank) => bank.accountName ?? '',
      title: AppLocalizations.of(context)!.selectBank,
    );
    if (selected != null) {
      setState(() => _selectedChequeBankId = selected.id);
    }
  }

  Widget _buildAccountField({
    required String label,
    required String? value,
    required String placeholder,
    required VoidCallback onTap,
    required String displayValue,
  }) {
    final text = value != null && value.isNotEmpty ? displayValue : placeholder;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: AppTextField(
        focusNode: _accountFocusNode,
        isFocused: _accountFocused,
        hintText: label,
        controller: TextEditingController(text: text),
        enabled: false,
        suffixIconData: Icons.arrow_drop_down,
        onTap: onTap,
      ),
    );
  }

  Future<void> _showCategoryPicker(
    List<ExpenseCategoryEntity> categories,
  ) async {
    final selected = await _showEntityPickerWithAdd<ExpenseCategoryEntity>(
      items: categories,
      query: '',
      labelSelector: (c) => c.name,
      subtitleSelector: (c) =>
          c.isSystem ? AppLocalizations.of(context)!.system : '',
      title: AppLocalizations.of(context)!.expenseCategory.split(' ').first,
      onAdd: (name) async {
        final newCategory = ExpenseCategoryEntity(
          id: const Uuid().v4(),
          name: name,
          isSystem: false,
        );
        final result = await context.read<ExpenseCategoryCubit>().addCategory(
          newCategory,
        );
        return result.fold((l) => null, (r) => newCategory);
      },
    );
    if (selected != null) {
      setState(() => _selectedCategory = selected);
    }
  }

  Future<void> _showPartyPicker(List<PartyEntity> parties) async {
    final selected = await _showEntityPickerWithAdd<PartyEntity>(
      items: parties,
      query: '',
      labelSelector: (p) => p.name,
      subtitleSelector: (p) => p.phoneNumber ?? '',
      title: AppLocalizations.of(context)!.selectParty,
      onAdd: (name) async {
        final orgId = await StorageHelper.getCompanyId;
        final newParty = PartyEntity(
          id: const Uuid().v4(),
          name: name,
          balance: 0,
          openingBalance: 0,
          organizationId: orgId,
        );
        final result = await context.read<PartyCubit>().addParty(newParty);
        return result.fold((error) {
          SnackBarUtils.error(
            context,
            '${AppLocalizations.of(context)!.failedToUpdate}: ${error.toString()}',
          );
          return null;
        }, (r) => r);
      },
    );
    if (selected != null) {
      setState(() {
        _selectedParty = selected;
        _partyError = false;
      });
    }
  }

  Future<void> _showBankPicker() async {
    if (_availableBanks.isEmpty) {
      SnackBarUtils.error(context, AppLocalizations.of(context)!.noBanks);
      return;
    }
    final selected = await _showEntityPicker<BankEntity>(
      items: _availableBanks,
      query: '',
      labelSelector: (bank) => bank.name,
      subtitleSelector: (bank) => bank.accountName ?? '',
      title: AppLocalizations.of(context)!.selectBank,
    );
    if (selected != null) {
      setState(() => _selectedBankId = selected.id);
    }
  }

  Future<void> _showWalletPicker() async {
    if (_availableWallets.isEmpty) {
      SnackBarUtils.error(context, AppLocalizations.of(context)!.noWallets);
      return;
    }
    final selected = await _showEntityPicker<WalletEntity>(
      items: _availableWallets,
      query: '',
      labelSelector: (wallet) => wallet.name,
      subtitleSelector: (_) => '',
      title: AppLocalizations.of(context)!.selectWallet,
    );
    if (selected != null) {
      setState(() => _selectedWalletId = selected.id);
    }
  }

  Future<T?> _showEntityPicker<T>({
    required List<T> items,
    required String query,
    required String Function(T item) labelSelector,
    required String Function(T item) subtitleSelector,
    required String title,
  }) async {
    String search = query;
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      builder: (modalContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            final filtered = items.where(
              (item) =>
                  labelSelector(
                    item,
                  ).toLowerCase().contains(search.toLowerCase()) ||
                  subtitleSelector(
                    item,
                  ).toLowerCase().contains(search.toLowerCase()),
            );

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.55,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(title, style: AppStyles.text16PxSemiBold(context)),
                    const SizedBox(height: 12),
                    AppTextField(
                      focusNode: FocusNode(),
                      isFocused: false,
                      hintText: AppLocalizations.of(context)!.search,
                      controller: TextEditingController(text: search)
                        ..selection = TextSelection.fromPosition(
                          TextPosition(offset: search.length),
                        ),
                      iconData: const Icon(Icons.search),
                      onChanged: (value) {
                        search = value;
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                AppLocalizations.of(context)!.noResults,
                              ),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final item = filtered.elementAt(index);
                                return ListTile(
                                  title: Text(labelSelector(item)),
                                  subtitle: Text(subtitleSelector(item)),
                                  onTap: () => Navigator.of(context).pop(item),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<T?> _showEntityPickerWithAdd<T>({
    required List<T> items,
    required String query,
    required String Function(T item) labelSelector,
    required String Function(T item) subtitleSelector,
    required String title,
    required Future<T?> Function(String name) onAdd,
  }) async {
    String search = query;
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      builder: (modalContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            final filtered = items.where(
              (item) =>
                  labelSelector(
                    item,
                  ).toLowerCase().contains(search.toLowerCase()) ||
                  subtitleSelector(
                    item,
                  ).toLowerCase().contains(search.toLowerCase()),
            );

            final exactMatch = filtered.any(
              (i) =>
                  labelSelector(i).toLowerCase() == search.trim().toLowerCase(),
            );

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.55,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(title, style: AppStyles.text16PxSemiBold(context)),
                    const SizedBox(height: 12),
                    AppTextField(
                      focusNode: FocusNode(),
                      isFocused: false,
                      hintText: AppLocalizations.of(context)!.search,
                      controller: TextEditingController(text: search)
                        ..selection = TextSelection.fromPosition(
                          TextPosition(offset: search.length),
                        ),
                      iconData: const Icon(Icons.search),
                      onChanged: (value) {
                        search = value;
                        setState(() {});
                      },
                    ),
                    if (search.isNotEmpty && !exactMatch) ...[
                      8.height,
                      ListTile(
                        leading: const Icon(
                          Icons.add_circle_outline,
                          color: AppColors.primaryColor,
                        ),
                        title: Text(
                          '${AppLocalizations.of(context)!.add} "$search"',
                        ),
                        onTap: () async {
                          final newItem = await onAdd(search);
                          if (newItem != null) {
                            Navigator.of(context).pop(newItem);
                          }
                        },
                      ),
                    ],
                    const SizedBox(height: 4),
                    Expanded(
                      child: filtered.isEmpty && (search.isEmpty || exactMatch)
                          ? Center(
                              child: Text(
                                AppLocalizations.of(context)!.noResults,
                              ),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final item = filtered.elementAt(index);
                                return ListTile(
                                  title: Text(labelSelector(item)),
                                  subtitle: Text(subtitleSelector(item)),
                                  onTap: () => Navigator.of(context).pop(item),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _bankLabel(String? id) {
    if (id == null || id.isEmpty) return '';
    final bank = _availableBanks.firstWhereOrNull((bank) => bank.id == id);
    return bank?.name ?? '';
  }

  String _walletLabel(String? id) {
    if (id == null || id.isEmpty) return '';
    final wallet = _availableWallets.firstWhereOrNull(
      (wallet) => wallet.id == id,
    );
    return wallet?.name ?? '';
  }

  Future<void> _pickDate(TextEditingController controller) async {
    final now = DateTime.now();
    DateTime initial;
    if (controller == _dateController) {
      initial = _selectedDate;
    } else if (controller == _chequeIssueDateController) {
      initial = _selectedChequeIssueDate ?? now;
    } else if (controller == _chequeDueDateController) {
      initial = _selectedChequeDueDate ?? now;
    } else {
      initial = now;
    }

    final picked = await showAppDatePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
      initialDate: initial,
    );
    if (picked != null) {
      setState(() {
        if (controller == _dateController) {
          _selectedDate = picked;
        } else if (controller == _chequeIssueDateController) {
          _selectedChequeIssueDate = picked;
        } else if (controller == _chequeDueDateController) {
          _selectedChequeDueDate = picked;
        }
        controller.text = DateHelper.format(context, picked);
      });
    }
  }

  Future<void> _saveExpense() async {
    if (_selectedParty == null) {
      setState(() => _partyError = true);
      SnackBarUtils.warning(context, AppLocalizations.of(context)!.selectParty);
      return;
    }
    if (_selectedCategory == null) {
      SnackBarUtils.warning(
        context,
        AppLocalizations.of(context)!.expenseCategory.split(' ').first,
      );
      return;
    }
    if (_amountController.text.trim().isEmpty) {
      SnackBarUtils.warning(context, AppLocalizations.of(context)!.amount);
      return;
    }
    final amount = double.tryParse(_amountController.text.trim()) ?? 0;
    if (amount <= 0) {
      SnackBarUtils.warning(context, AppLocalizations.of(context)!.amount);
      return;
    }

    if (_selectedMode == PaymentMode.bank && _selectedBankId == null) {
      SnackBarUtils.warning(context, AppLocalizations.of(context)!.selectBank);
      return;
    }
    if (_selectedMode == PaymentMode.wallet && _selectedWalletId == null) {
      SnackBarUtils.warning(
        context,
        AppLocalizations.of(context)!.selectWallet,
      );
      return;
    }
    if (_selectedMode == PaymentMode.cheque) {
      if (_chequeNumberController.text.trim().isEmpty) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(context)!.chequeNumber,
        );
        return;
      }
      if (_selectedChequeBankId == null) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(context)!.selectBank,
        );
        return;
      }
    }

    // Balance Validation
    if (_selectedMode == PaymentMode.bank && _selectedBankId != null) {
      final bank = _availableBanks.firstWhereOrNull(
        (b) => b.id == _selectedBankId,
      );
      if (bank != null && bank.balance < _grandTotal) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(
            context,
          )!.insufficientBalance(CurrencyFormatter.format(bank.balance)),
        );
        return;
      }
    } else if (_selectedMode == PaymentMode.wallet &&
        _selectedWalletId != null) {
      final wallet = _availableWallets.firstWhereOrNull(
        (w) => w.id == _selectedWalletId,
      );
      if (wallet != null && wallet.balance < _grandTotal) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(
            context,
          )!.insufficientBalance(CurrencyFormatter.format(wallet.balance)),
        );
        return;
      }
    } else if (_selectedMode == PaymentMode.cheque &&
        _selectedChequeBankId != null) {
      final bank = _availableBanks.firstWhereOrNull(
        (b) => b.id == _selectedChequeBankId,
      );
      if (bank != null && bank.balance < _grandTotal) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(
            context,
          )!.insufficientBalanceCheque(CurrencyFormatter.format(bank.balance)),
        );
        return;
      }
    } else if (_selectedMode == PaymentMode.cash) {
      final allWallets = context.read<WalletCubit>().state.wallets;
      final cashWallet = allWallets.firstWhereOrNull((w) => w.isSystem);
      if (cashWallet != null && cashWallet.balance < _grandTotal) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(
            context,
          )!.insufficientBalance(CurrencyFormatter.format(cashWallet.balance)),
        );
        return;
      }
    }

    try {
      final now = DateTime.now().toIso8601String();
      final transactionId = const Uuid().v4();
      final orgId = await StorageHelper.getCompanyId;
      final expenseDate = _selectedDate;
      final finalCreatedAt = DateTime(
        expenseDate.year,
        expenseDate.month,
        expenseDate.day,
        DateTime.now().hour,
        DateTime.now().minute,
        DateTime.now().second,
      ).toIso8601String();

      await DatabaseHelper.runTransaction((txn) async {
        final transactionValues = {
          'id': transactionId,
          'party_id': _selectedParty?.id,
          'transaction_type': 'Expense',
          'amount': _grandTotal,
          'paid_amount': _grandTotal,
          'discount': _overallDiscount,
          'vat': _overallTax,
          'additional_charge': 0,
          'service_charge': 0,
          'payment_mode': _selectedMode.name,
          'bank_id': _selectedMode == PaymentMode.bank
              ? _selectedBankId
              : (_selectedMode == PaymentMode.cheque
                    ? _selectedChequeBankId
                    : null),
          'wallet_id': _selectedMode == PaymentMode.wallet
              ? _selectedWalletId
              : null,
          'category_id': _selectedCategory!.id,
          'notes': _remarksController.text.trim(),
          'org_user_id': null,
          'transaction_date': _selectedDate.toIso8601String(),
          'created_at': finalCreatedAt,
          'updated_at': now,
          'photos': _selectedImageBytes,
        };
        await txn.insert('transactions', transactionValues);
        await SyncLogger.log(
          tableName: 'transactions',
          operation: 'insert',
          values: transactionValues,
          txn: txn,
          triggerSync: false,
        );

        // Update Cash/Bank/Wallet Balance (Decrease)
        if (_selectedMode == PaymentMode.bank && _selectedBankId != null) {
          final bankRows = await txn.query(
            'banks',
            where: 'id = ?',
            whereArgs: [_selectedBankId],
          );
          if (bankRows.isNotEmpty) {
            final current = _parseAmount(bankRows.first['balance']);
            final update = {
              'balance': current - _grandTotal,
              'updated_at': now,
            };
            await txn.update(
              'banks',
              update,
              where: 'id = ?',
              whereArgs: [_selectedBankId],
            );
            await SyncLogger.log(
              tableName: 'banks',
              operation: 'update',
              values: update,
              whereArgs: {'id': _selectedBankId},
              txn: txn,
              triggerSync: false,
            );
          }
        } else if (_selectedMode == PaymentMode.wallet &&
            _selectedWalletId != null) {
          final walletRows = await txn.query(
            'wallets',
            where: 'id = ?',
            whereArgs: [_selectedWalletId],
          );
          if (walletRows.isNotEmpty) {
            final current = _parseAmount(walletRows.first['balance']);
            final update = {
              'balance': current - _grandTotal,
              'updated_at': now,
            };
            await txn.update(
              'wallets',
              update,
              where: 'id = ?',
              whereArgs: [_selectedWalletId],
            );
            await SyncLogger.log(
              tableName: 'wallets',
              operation: 'update',
              values: update,
              whereArgs: {'id': _selectedWalletId},
              txn: txn,
              triggerSync: false,
            );
          }
        } else if (_selectedMode == PaymentMode.cash && orgId != null) {
          final cashRows = await txn.query(
            'wallets',
            where: 'organization_id = ? AND is_system = 1',
            whereArgs: [orgId],
          );
          if (cashRows.isNotEmpty) {
            final current = _parseAmount(cashRows.first['balance']);
            final update = {
              'balance': current - _grandTotal,
              'updated_at': now,
            };
            await txn.update(
              'wallets',
              update,
              where: 'id = ?',
              whereArgs: [cashRows.first['id']],
            );
            await SyncLogger.log(
              tableName: 'wallets',
              operation: 'update',
              values: update,
              whereArgs: {'id': cashRows.first['id']},
              txn: txn,
              triggerSync: false,
            );
          }
        }

        if (_selectedMode == PaymentMode.cheque) {
          final chequeValues = {
            'id': const Uuid().v4(),
            'transaction_id': transactionId,
            'cheque_number': _chequeNumberController.text.trim(),
            'cheque_type': 'issued',
            'deposited_bank_id': null,
            'issued_bank_id': _selectedChequeBankId,
            'issue_date': (_selectedChequeIssueDate ?? DateTime.now())
                .toIso8601String()
                .split('T')
                .first,
            'due_date': _selectedChequeDueDate
                ?.toIso8601String()
                .split('T')
                .first,
            'amount': _grandTotal,
            'status': 'Issued',
            'created_at': now,
            'updated_at': now,
          };
          await txn.insert('cheques', chequeValues);
          await SyncLogger.log(
            tableName: 'cheques',
            operation: 'insert',
            values: chequeValues,
            txn: txn,
            triggerSync: false,
          );

          // Schedule notification at 9:30 AM on due date
          if (_selectedChequeDueDate != null) {
            final dueDate = _selectedChequeDueDate!;
            final scheduledTime = DateTime(
              dueDate.year,
              dueDate.month,
              dueDate.day,
              9, // 9:30 AM
              30,
            );
            if (scheduledTime.isAfter(DateTime.now())) {
              final chequeNum = _chequeNumberController.text.trim();
              final notifId = chequeValues['id'].hashCode.abs() % 100000;
              LocalNotificationService().scheduleNotification(
                id: notifId,
                title: 'Cheque Due Today',
                body:
                    'Cheque #$chequeNum of Rs. ${CurrencyFormatter.format(_grandTotal, withDecimals: true)} is due today. Bank opens at 10 AM.',
                scheduledDate: scheduledTime,
                payload: 'cheque_due_$chequeNum',
              );
            }
          }
        }
      });

      SyncLogger.triggerSync();
      if (mounted) {
        context.read<TransactionCubit>().loadTransactions();
        context.read<DashboardCubit>().loadDashboardData();
        context.read<BankCubit>().loadBanks();
        context.read<WalletCubit>().loadWallets();

        SnackBarUtils.success(
          context,
          AppLocalizations.of(context)!.expenseSavedSuccess,
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      SnackBarUtils.error(
        context,
        '${AppLocalizations.of(context)!.errorSavingExpense}: $e',
      );
    }
  }

  double _parseAmount(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }
}
