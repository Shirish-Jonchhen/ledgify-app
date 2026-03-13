import 'package:ledgify/src/app/presentation/widgets/app_date_picker.dart';
import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:collection/collection.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/app/presentation/widgets/dotted_border_container.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/app/presentation/widgets/app_image_picker.dart';
import 'dart:typed_data';
import 'package:ledgify/src/core/databse_repositories/sync_logger.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_entity.dart';
import 'package:ledgify/src/features/bank/domain/entities/bank_entity.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/unit_entity.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_state.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_state.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_state.dart';
import 'package:ledgify/src/features/wallet/domain/entities/wallet_entity.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:uuid/uuid.dart';
import 'package:ledgify/src/core/services/local_notification_service.dart';

@RoutePage()
class AddSalesReturnPage extends StatefulWidget {
  const AddSalesReturnPage({super.key});

  @override
  State<AddSalesReturnPage> createState() => _AddSalesReturnPageState();
}

enum PaymentMode { cash, bank, wallet, cheque }

class _AddSalesReturnPageState extends State<AddSalesReturnPage> {
  final List<_SalesReturnLine> _lines = [];
  PartyEntity? _selectedParty;
  PaymentMode _selectedMode = PaymentMode.cash;
  final _overallDiscountAmountController = TextEditingController();
  final _overallDiscountPercentController = TextEditingController();
  final _overallTaxController = TextEditingController();
  bool _applyVat = false;
  bool _partialPayment = false;
  final _paidAmountController = TextEditingController(text: '0');
  String? _selectedBankId;
  String? _selectedChequeBankId;
  String? _selectedWalletId;
  final _chequeNumberController = TextEditingController();
  final _chequeIssueDateController = TextEditingController();
  final _chequeDueDateController = TextEditingController();
  final _remarksController = TextEditingController();
  final _additionalChargeController = TextEditingController(text: '0');
  final _serviceChargeController = TextEditingController(text: '0');
  final _transactionDateController = TextEditingController();
  bool _isUpdatingOverallDiscount = false;
  DateTime _selectedTransactionDate = DateTime.now();
  DateTime? _selectedChequeIssueDate;
  DateTime? _selectedChequeDueDate;
  Uint8List? _selectedImageBytes;

  final _chequeNumberFocusNode = FocusNode();
  final _remarksFocusNode = FocusNode();
  final _chequeIssueDateFocusNode = FocusNode();
  final _chequeDueDateFocusNode = FocusNode();
  final _paidAmountFocusNode = FocusNode();
  final _discountAmountFocusNode = FocusNode();
  final _discountPercentFocusNode = FocusNode();
  final _taxFocusNode = FocusNode();
  final _partyFocusNode = FocusNode();
  final _accountFocusNode = FocusNode();
  final _additionalChargeFocusNode = FocusNode();
  final _serviceChargeFocusNode = FocusNode();

  bool _chequeNumberFocused = false;
  bool _chequeIssueDateFocused = false;
  bool _chequeDueDateFocused = false;
  bool _paidAmountFocused = false;
  bool _discountAmountFocused = false;
  bool _discountPercentFocused = false;
  bool _taxFocused = false;
  bool _partyFocused = false;
  bool _accountFocused = false;
  bool _remarksFocused = false;
  bool _additionalChargeFocused = false;
  bool _serviceChargeFocused = false;

  List<UnitEntity> get _availableUnits {
    final state = context.read<UnitCubit>().state;
    if (state is UnitStateSuccess) {
      return state.units;
    }
    return [];
  }

  List<ProductEntity> get _availableProducts {
    final state = context.read<InventoryCubit>().state;
    if (state is InventoryStateSuccess) {
      return state.products;
    }
    return [];
  }

  List<BankEntity> get _availableBanks {
    final state = context.read<BankCubit>().state;
    // if (state is Bank) {
    //   return state.banks;
    // }
    return state.banks;
  }

  List<WalletEntity> get _availableWallets {
    final state = context.read<WalletCubit>().state;

    return state.wallets.where((wallet) => !wallet.isSystem).toList();
  }

  @override
  void dispose() {
    _overallDiscountAmountController.dispose();
    _overallDiscountPercentController.dispose();
    _overallTaxController.dispose();
    _paidAmountController.dispose();
    _chequeNumberController.dispose();
    _chequeIssueDateController.dispose();
    _chequeDueDateController.dispose();
    _remarksController.dispose();
    _additionalChargeController.dispose();
    _serviceChargeController.dispose();
    _transactionDateController.dispose();

    _chequeNumberFocusNode.dispose();
    _chequeIssueDateFocusNode.dispose();
    _chequeDueDateFocusNode.dispose();
    _paidAmountFocusNode.dispose();
    _discountAmountFocusNode.dispose();
    _discountPercentFocusNode.dispose();
    _taxFocusNode.dispose();
    _partyFocusNode.dispose();
    _accountFocusNode.dispose();
    _remarksFocusNode.dispose();
    _additionalChargeFocusNode.dispose();
    _serviceChargeFocusNode.dispose();
    super.dispose();
  }

  double get _subtotal => _lines.fold(
    0,
    (sum, line) => sum + (line.quantity * line.price) - (line.discount ?? 0),
  );

  double get _overallDiscount =>
      double.tryParse(_overallDiscountAmountController.text.trim()) ?? 0;

  double get _overallTax =>
      double.tryParse(_overallTaxController.text.trim()) ?? 0;

  double get _additionalCharge =>
      double.tryParse(_additionalChargeController.text.trim()) ?? 0;

  double get _serviceCharge =>
      double.tryParse(_serviceChargeController.text.trim()) ?? 0;

  double get _grandTotal =>
      (_subtotal - _overallDiscount) +
      _overallTax +
      _additionalCharge +
      _serviceCharge;

  @override
  void initState() {
    super.initState();
    _transactionDateController.text = DateHelper.format(
      context,
      _selectedTransactionDate,
    );
    _setupFocusNodes();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PartyCubit>().loadParties();
      context.read<InventoryCubit>().loadProducts();
      context.read<UnitCubit>().loadUnits();
      context.read<BankCubit>().loadBanks();
      context.read<WalletCubit>().loadWallets();
      _refreshOverallDiscountFromPercent();
      _syncPaidWithTotal();
    });
    _overallDiscountAmountController.addListener(
      _onOverallDiscountAmountChanged,
    );
    _overallDiscountPercentController.addListener(
      _onOverallDiscountPercentChanged,
    );
  }

  void _setupFocusNodes() {
    _chequeNumberFocusNode.addListener(() {
      setState(() => _chequeNumberFocused = _chequeNumberFocusNode.hasFocus);
    });
    _chequeIssueDateFocusNode.addListener(() {
      setState(() {
        _chequeIssueDateFocused = _chequeIssueDateFocusNode.hasFocus;
      });
    });
    _chequeDueDateFocusNode.addListener(() {
      setState(() => _chequeDueDateFocused = _chequeDueDateFocusNode.hasFocus);
    });
    _paidAmountFocusNode.addListener(() {
      setState(() => _paidAmountFocused = _paidAmountFocusNode.hasFocus);
    });
    _discountAmountFocusNode.addListener(() {
      setState(
        () => _discountAmountFocused = _discountAmountFocusNode.hasFocus,
      );
    });
    _discountPercentFocusNode.addListener(() {
      setState(() {
        _discountPercentFocused = _discountPercentFocusNode.hasFocus;
      });
    });
    _taxFocusNode.addListener(() {
      setState(() => _taxFocused = _taxFocusNode.hasFocus);
    });
    _partyFocusNode.addListener(() {
      setState(() => _partyFocused = _partyFocusNode.hasFocus);
    });
    _accountFocusNode.addListener(() {
      setState(() => _accountFocused = _accountFocusNode.hasFocus);
    });
    _remarksFocusNode.addListener(() {
      setState(() => _remarksFocused = _remarksFocusNode.hasFocus);
    });
    _additionalChargeFocusNode.addListener(() {
      setState(
        () => _additionalChargeFocused = _additionalChargeFocusNode.hasFocus,
      );
    });
    _serviceChargeFocusNode.addListener(() {
      setState(() => _serviceChargeFocused = _serviceChargeFocusNode.hasFocus);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: false,
        title: Text(
          l10n.addSalesReturn,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : AppColors.textPrimary,
        ),
      ),
      body: BlocBuilder<PartyCubit, PartyState>(
        builder: (context, partyState) {
          final List<PartyEntity> parties = partyState is PartyStateSuccess
              ? partyState.parties.where((p) => !p.isSystem).toList()
              : [];
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.partyCustomer.split(' / ').first,
                    style: AppStyles.text14PxSemiBold(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  8.height,
                  _buildPartySelector(parties),
                  20.height,
                  Text(
                    AppLocalizations.of(context)!.date,
                    style: AppStyles.text14PxSemiBold(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  8.height,
                  AppTextField(
                    focusNode: FocusNode(),
                    isFocused: false,
                    hintText: AppLocalizations.of(context)!.date,
                    controller: _transactionDateController,
                    enabled: false,
                    suffixIconData: Icons.calendar_today_rounded,
                    onTap: () => _pickDate(_transactionDateController),
                  ),
                  20.height,
                  Text(
                    l10n.paymentMode,
                    style: AppStyles.text14PxSemiBold(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  8.height,
                  _buildPaymentChips(),
                  _buildChequeFields(),
                  _buildAccountSelector(),
                  24.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.products,
                        style: AppStyles.text16PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      TextButton(
                        onPressed: () => _openProductModal(),
                        child: Text(
                          '${l10n.add} ${l10n.productName.split(' ').first}',
                          style: AppStyles.text14PxSemiBold(
                            context,
                          ).copyWith(color: AppColors.primaryBlue),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  ..._buildSaleLines(),
                  if (_lines.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: DottedBorderContainer(
                        color: isDark
                            ? AppColors.whiteColor.withOpacity(0.25)
                            : AppColors.textPrimary.withOpacity(0.3),
                        onTap: () => _openProductModal(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24.0),
                          child: Center(
                            child: Text(
                              l10n.addItem,
                              style: AppStyles.text14PxRegular(context)
                                  .copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  32.height,
                  _buildDiscountTaxFields(),
                  24.height,
                  _buildSummaryCard(),
                  16.height,
                  _buildPaymentSection(),
                  24.height,
                  AppLabelledTextField(
                    label: l10n.remarksOptional,
                    child: AppTextField(
                      focusNode: _remarksFocusNode,
                      isFocused: _remarksFocused,
                      hintText: l10n.addRemarksHint,
                      controller: _remarksController,
                      maxLines: 3,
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
                    title: l10n.saveSalesReturn,
                    onPressed: _saveSalesReturn,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPartySelector(List<PartyEntity> parties) {
    final label =
        _selectedParty?.name ?? AppLocalizations.of(context)!.selectParty;
    return AppTextField(
      focusNode: _partyFocusNode,
      isFocused: _partyFocused,
      hintText: AppLocalizations.of(context)!.partyCustomer.split(' / ').first,
      controller: TextEditingController(text: label),
      enabled: false,
      suffixIconData: Icons.arrow_drop_down,
      onTap: () => _showPartyPicker(parties),
    );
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

  Widget _buildAccountSelector() {
    switch (_selectedMode) {
      case PaymentMode.bank:
        return _buildAccountField(
          label: AppLocalizations.of(context)!.bank,
          value: _selectedBankId,
          placeholder: AppLocalizations.of(context)!.selectBank,
          onTap: _showBankPicker,
          displayValue: _bankLabel(_selectedBankId),
        );
      case PaymentMode.wallet:
        return _buildAccountField(
          label: AppLocalizations.of(context)!.wallet,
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

  Future<void> _showBankPicker() async {
    if (_availableBanks.isEmpty) {
      SnackBarUtils.error(context, AppLocalizations.of(context)!.noBanks);
      return;
    }
    String query = '';
    final selected = await _showEntityPicker<BankEntity>(
      items: _availableBanks,
      query: query,
      labelSelector: (bank) => bank.name,
      subtitleSelector: (bank) {
        if (bank.shortName?.isNotEmpty == true) {
          return bank.shortName!;
        }
        return bank.accountName ?? '';
      },
      title: AppLocalizations.of(context)!.selectBank,
    );
    if (selected != null) {
      setState(() => _selectedBankId = selected.id);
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
      subtitleSelector: (bank) {
        if (bank.shortName?.isNotEmpty == true) {
          return bank.shortName!;
        }
        return bank.accountName ?? '';
      },
      title: AppLocalizations.of(context)!.selectBank,
    );
    if (selected != null) {
      setState(() => _selectedChequeBankId = selected.id);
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
                    Text(
                      title,
                      style: AppStyles.text16PxSemiBold(context).textColor,
                    ),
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

  String _bankLabel(String? id) {
    if (id == null || id.isEmpty) {
      return '';
    }
    final bank = _availableBanks.firstWhereOrNull((bank) => bank.id == id);
    if (bank == null) return '';
    return bank.name;
  }

  String _walletLabel(String? id) {
    if (id == null || id.isEmpty) {
      return '';
    }
    final wallet = _availableWallets.firstWhereOrNull(
      (wallet) => wallet.id == id,
    );
    if (wallet == null) return '';
    return wallet.name;
  }

  void _onPaymentModeChanged(PaymentMode mode) {
    setState(() {
      _selectedMode = mode;
      if (mode != PaymentMode.bank) {
        _selectedBankId = null;
      }
      if (mode != PaymentMode.wallet) {
        _selectedWalletId = null;
      }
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

  Future<void> _pickDate(TextEditingController controller) async {
    final now = DateTime.now();
    DateTime initial;
    if (controller == _transactionDateController) {
      initial = _selectedTransactionDate;
    } else if (controller == _chequeIssueDateController) {
      initial = _selectedChequeIssueDate ?? now;
    } else if (controller == _chequeDueDateController) {
      initial = _selectedChequeDueDate ?? now;
    } else {
      initial = now;
    }

    final picked = await showAppDatePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
      initialDate: initial,
    );
    if (picked != null) {
      setState(() {
        if (controller == _transactionDateController) {
          _selectedTransactionDate = picked;
        } else if (controller == _chequeIssueDateController) {
          _selectedChequeIssueDate = picked;
        } else if (controller == _chequeDueDateController) {
          _selectedChequeDueDate = picked;
        }
        controller.text = DateHelper.format(context, picked);
      });
    }
  }

  List<Widget> _buildSaleLines() {
    return _lines.asMap().entries.map((entry) {
      final index = entry.key;
      final line = entry.value;
      final quantityText = _formatAmount(line.quantity);
      final lineTotal = (line.quantity * line.price) - (line.discount ?? 0);
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          title: Text(line.productName),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${line.unitLabel} · $quantityText × Rs. ${CurrencyFormatter.format(line.price, withDecimals: true)}',
              ),
              const SizedBox(height: 4),
              Text(
                '${AppLocalizations.of(context)!.discountAmt}: Rs. ${CurrencyFormatter.format(line.discount ?? 0, withDecimals: true)} (${line.discountPercent.toStringAsFixed(2)}%)',
                style: AppStyles.text12PxRegular(
                  context,
                ).copyWith(color: AppColors.textSecondary),
              ),
              Text(
                '${AppLocalizations.of(context)!.totalAfterDiscount}: Rs. ${CurrencyFormatter.format(lineTotal, withDecimals: true)}',
                style: AppStyles.text12PxRegular(
                  context,
                ).copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () =>
                    _openProductModal(existing: line, index: index),
                icon: const Icon(Icons.edit),
              ),
              IconButton(
                onPressed: () => _removeLine(index),
                icon: const Icon(Icons.delete),
                color: AppColors.negativeColor,
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  double get _paidAmount =>
      double.tryParse(_paidAmountController.text.trim()) ?? 0;

  double get _dueAmount =>
      (_grandTotal - _paidAmount).clamp(0, double.infinity);

  Widget _buildSummaryCard() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.subtotal,
                style: AppStyles.text14PxRegular(context).copyWith(
                  color: isDark ? AppColors.whiteColor : AppColors.textPrimary,
                ),
              ),
              Text(
                'Rs. ${CurrencyFormatter.format(_subtotal, withDecimals: true)}',
                style: AppStyles.text16PxSemiBold(context).copyWith(
                  color: isDark ? AppColors.whiteColor : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${AppLocalizations.of(context)!.discountAmt}: Rs. ${CurrencyFormatter.format(_overallDiscount, withDecimals: true)}',
                style: AppStyles.text12PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
              Text(
                '${AppLocalizations.of(context)!.vatTax}: Rs. ${CurrencyFormatter.format(_overallTax, withDecimals: true)}',
                style: AppStyles.text12PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                AppLocalizations.of(context)!.total,
                style: AppStyles.text14PxRegular(context).copyWith(
                  color: isDark ? AppColors.whiteColor : AppColors.textPrimary,
                ),
              ),
              Text(
                'Rs. ${CurrencyFormatter.format(_grandTotal, withDecimals: true)}',
                style: AppStyles.text16PxSemiBold(context).copyWith(
                  color: isDark ? AppColors.whiteColor : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentChips() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final items = PaymentMode.values.map((mode) {
      final label = _paymentLabel(mode);
      final isSelected = _selectedMode == mode;
      return Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: ChoiceChip(
          label: Text(label),
          selected: isSelected,
          onSelected: (_) => _onPaymentModeChanged(mode),
          selectedColor: isDark
              ? AppColors.primaryColor
              : AppColors.primaryColor,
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

  Widget _buildPaymentSection() {
    final paid = _partialPayment ? _paidAmount : _grandTotal;
    final due = (_grandTotal - paid).clamp(0, double.infinity);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              AppLocalizations.of(context)!.payment,
              style: AppStyles.text14PxSemiBold(context).textColor,
            ),
            const Spacer(),
            Text(AppLocalizations.of(context)!.partialPayment),
            Switch(
              value: _partialPayment,
              onChanged: _togglePartialPayment,
              activeColor: AppColors.primaryColor,
            ),
          ],
        ),
        if (_partialPayment)
          AppLabelledTextField(
            label: AppLocalizations.of(context)!.paidAmount,
            child: AppTextField(
              focusNode: _paidAmountFocusNode,
              isFocused: _paidAmountFocused,
              hintText: '0',
              controller: _paidAmountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() {}),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              AppLocalizations.of(context)!.paidAmountFull(
                CurrencyFormatter.format(_grandTotal, withDecimals: true),
              ),
              style: AppStyles.text12PxRegular(
                context,
              ).copyWith(color: AppColors.textSecondary),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          '${AppLocalizations.of(context)!.remainingToReceive}: Rs. ${CurrencyFormatter.format(due, withDecimals: true)}',
          style: AppStyles.text12PxRegular(
            context,
          ).copyWith(color: AppColors.textSecondary),
        ),
        if (paid + due != _grandTotal)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              AppLocalizations.of(context)!.paidRemainingMustEqualTotal,
              style: AppStyles.text12PxRegular(
                context,
              ).copyWith(color: AppColors.negativeColor),
            ),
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
                  onChanged: (_) => setState(() {}),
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
                  onChanged: (_) => setState(() {}),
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
                  label: AppLocalizations.of(context)!.vatTax,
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
            child: Text(
              AppLocalizations.of(context)!.autoTax(
                CurrencyFormatter.format(_overallTax, withDecimals: true),
              ),
              style: AppStyles.text12PxRegular(
                context,
              ).copyWith(color: AppColors.textSecondary),
            ),
          ),
        12.height,
        Row(
          children: [
            Expanded(
              child: AppLabelledTextField(
                label: AppLocalizations.of(context)!.additionalCharges,
                child: AppTextField(
                  focusNode: _additionalChargeFocusNode,
                  isFocused: _additionalChargeFocused,
                  hintText: '0',
                  controller: _additionalChargeController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppLabelledTextField(
                label: AppLocalizations.of(context)!.serviceCharge,
                child: AppTextField(
                  focusNode: _serviceChargeFocusNode,
                  isFocused: _serviceChargeFocused,
                  hintText: '0',
                  controller: _serviceChargeController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _removeLine(int index) {
    setState(() => _lines.removeAt(index));
    _refreshOverallDiscountFromPercent();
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
            '${AppLocalizations.of(context)!.failedToAddParty}: ${error.toString()}',
          );
          return null;
        }, (r) => r);
      },
    );
    if (selected != null) {
      setState(() => _selectedParty = selected);
    }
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
                      hintText: AppLocalizations.of(context)!.searchOrAddNew,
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

  Future<void> _openProductModal({
    _SalesReturnLine? existing,
    int? index,
  }) async {
    final selectedLine = await showModalBottomSheet<_SalesReturnLine>(
      context: context,
      isScrollControlled: true,
      builder: (modalContext) {
        return _ProductLineModal(
          existing: existing,
          products: _availableProducts,
          units: _availableUnits,
        );
      },
    );

    if (selectedLine == null) return;
    setState(() {
      if (index != null) {
        _lines[index] = selectedLine;
      } else {
        _lines.add(selectedLine);
      }
    });
    _refreshOverallDiscountFromPercent();
  }

  Future<void> _saveSalesReturn() async {
    if (_lines.isEmpty) {
      SnackBarUtils.warning(
        context,
        AppLocalizations.of(context)!.addAtLeastOneItem,
      );
      return;
    }
    if (_selectedParty == null) {
      SnackBarUtils.warning(context, AppLocalizations.of(context)!.selectParty);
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
      if (_selectedChequeBankId == null) {
        SnackBarUtils.warning(
          context,
          AppLocalizations.of(context)!.chooseIssuedBank,
        );
        return;
      }
      if (_chequeNumberController.text.trim().isEmpty) {
        SnackBarUtils.error(
          context,
          AppLocalizations.of(context)!.enterChequeNumber,
        );
        return;
      }
    }
    final paid = _partialPayment ? _paidAmount : _grandTotal;
    if (_partialPayment && paid > _grandTotal) {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(context)!.paidAmountCannotExceedTotal,
      );
      return;
    }

    final businessTotal = _grandTotal - _serviceCharge;
    final netPaidToCustomer = (paid - _serviceCharge).clamp(
      0.0,
      double.infinity,
    );
    final netDue = (businessTotal - netPaidToCustomer).clamp(
      0.0,
      double.infinity,
    );
    final totalDeduction = (paid).clamp(0.0, double.infinity);

    // Balance Validation
    if (paid > 0) {
      if (_selectedMode == PaymentMode.bank && _selectedBankId != null) {
        final bank = _availableBanks.firstWhereOrNull(
          (b) => b.id == _selectedBankId,
        );
        if (bank != null && bank.balance < paid) {
          SnackBarUtils.warning(
            context,
            'Insufficient bank balance. Available: Rs. ${CurrencyFormatter.format(bank.balance)}',
          );
          return;
        }
      } else if (_selectedMode == PaymentMode.wallet &&
          _selectedWalletId != null) {
        final wallet = _availableWallets.firstWhereOrNull(
          (w) => w.id == _selectedWalletId,
        );
        if (wallet != null && wallet.balance < paid) {
          SnackBarUtils.warning(
            context,
            'Insufficient wallet balance. Available: Rs. ${CurrencyFormatter.format(wallet.balance)}',
          );
          return;
        }
      } else if (_selectedMode == PaymentMode.cheque &&
          _selectedChequeBankId != null) {
        final bank = _availableBanks.firstWhereOrNull(
          (b) => b.id == _selectedChequeBankId,
        );
        if (bank != null && bank.balance < paid) {
          SnackBarUtils.warning(
            context,
            'Insufficient bank balance for cheque. Available: Rs. ${CurrencyFormatter.format(bank.balance)}',
          );
          return;
        }
      } else if (_selectedMode == PaymentMode.cash) {
        final allWallets = context.read<WalletCubit>().state.wallets;
        final cashWallet = allWallets.firstWhereOrNull((w) => w.isSystem);
        if (cashWallet != null && cashWallet.balance < paid) {
          SnackBarUtils.warning(
            context,
            'Insufficient cash balance. Available: Rs. ${CurrencyFormatter.format(cashWallet.balance)}',
          );
          return;
        }
      }
    }

    try {
      final now = DateTime.now().toIso8601String();
      final transactionId = const Uuid().v4();

      final orgId =
          _selectedParty?.organizationId ?? await StorageHelper.getCompanyId;

      await DatabaseHelper.runTransaction((txn) async {
        final transactionValues = {
          'id': transactionId,
          'party_id': _selectedParty!.id,
          'transaction_type': 'Sales Return',
          'amount': _grandTotal,
          'paid_amount': paid,
          'discount': _overallDiscount,
          'vat': _overallTax,
          'additional_charge': _additionalCharge,
          'service_charge': _serviceCharge,
          'payment_mode': _selectedMode.name,
          'bank_id': _selectedMode == PaymentMode.bank ? _selectedBankId : null,
          'wallet_id': _selectedMode == PaymentMode.wallet
              ? _selectedWalletId
              : null,
          'notes': _remarksController.text.trim(),
          'org_user_id': null,
          'transaction_date': _selectedTransactionDate.toIso8601String(),
          'created_at': now,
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

        for (final line in _lines) {
          double factor = 1;
          if (line.unitId.isNotEmpty) {
            final unitRows = await txn.query(
              'product_units',
              where: 'product_id = ? AND unit_id = ?',
              whereArgs: [line.productId, line.unitId],
            );
            if (unitRows.isNotEmpty) {
              final raw = unitRows.first['factor'];
              if (raw is num) {
                factor = raw.toDouble();
              } else if (raw != null) {
                factor = double.tryParse(raw.toString()) ?? 1;
              }
            }
          }
          final lineTotal = (line.quantity * line.price) - (line.discount ?? 0);
          final lineValues = {
            'id': const Uuid().v4(),
            'transaction_id': transactionId,
            'product_id': line.productId,
            'unit_id': line.unitId.isEmpty ? null : line.unitId,
            'quantity': line.quantity,
            'factor': factor,
            'unit_price': line.price,
            'total_price': lineTotal,
            'created_at': now,
            'updated_at': now,
          };
          await txn.insert('transaction_line_items', lineValues);
          await SyncLogger.log(
            tableName: 'transaction_line_items',
            operation: 'insert',
            values: lineValues,
            txn: txn,
            triggerSync: false,
          );

          final product = _availableProducts.firstWhereOrNull(
            (p) => p.id == line.productId,
          );
          final isGoods = product?.type?.toLowerCase() == 'goods';
          if (isGoods && orgId != null) {
            final quantityDelta = (line.quantity * factor);
            final stockValues = {
              'id': const Uuid().v4(),
              'organization_id': orgId,
              'product_id': line.productId,
              'transaction_id': transactionId,
              'quantity': quantityDelta,
              'created_by_org_user_id': null,
              'created_at': now,
              'updated_at': now,
            };
            await txn.insert('stock_ledgers', stockValues);
            await SyncLogger.log(
              tableName: 'stock_ledgers',
              operation: 'insert',
              values: stockValues,
              txn: txn,
              triggerSync: false,
            );

            final productRows = await txn.query(
              'products',
              where: 'id = ?',
              whereArgs: [line.productId],
            );
            if (productRows.isNotEmpty) {
              final currentStockRaw = productRows.first['stock'];
              final currentStock = currentStockRaw is num
                  ? currentStockRaw.toDouble()
                  : double.tryParse(currentStockRaw?.toString() ?? '') ?? 0;
              final newStock = currentStock + quantityDelta;
              final productUpdate = {'stock': newStock, 'updated_at': now};
              await txn.update(
                'products',
                productUpdate,
                where: 'id = ?',
                whereArgs: [line.productId],
              );
              await SyncLogger.log(
                tableName: 'products',
                operation: 'update',
                values: productUpdate,
                whereArgs: {'id': line.productId},
                txn: txn,
                triggerSync: false,
              );
            }
          }
        }

        if (netDue > 0) {
          final partyRows = await txn.query(
            'parties',
            where: 'id = ?',
            whereArgs: [_selectedParty!.id],
          );
          final currentBalanceRaw = partyRows.isNotEmpty
              ? partyRows.first['balance']
              : 0;
          final currentBalance = currentBalanceRaw is num
              ? currentBalanceRaw.toDouble()
              : double.tryParse(currentBalanceRaw?.toString() ?? '') ?? 0;
          final newBalance = currentBalance - netDue;
          final partyUpdate = {'balance': newBalance, 'updated_at': now};
          await txn.update(
            'parties',
            partyUpdate,
            where: 'id = ?',
            whereArgs: [_selectedParty!.id],
          );
          await SyncLogger.log(
            tableName: 'parties',
            operation: 'update',
            values: partyUpdate,
            whereArgs: {'id': _selectedParty!.id},
            txn: txn,
            triggerSync: false,
          );
        }

        if (totalDeduction > 0) {
          if (_selectedMode == PaymentMode.bank && _selectedBankId != null) {
            final bankRows = await txn.query(
              'banks',
              where: 'id = ?',
              whereArgs: [_selectedBankId],
            );
            if (bankRows.isNotEmpty) {
              final currentRaw = bankRows.first['balance'];
              final current = currentRaw is num
                  ? currentRaw.toDouble()
                  : double.tryParse(currentRaw?.toString() ?? '') ?? 0;
              final update = {
                'balance': current - totalDeduction,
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
              final currentRaw = walletRows.first['balance'];
              final current = currentRaw is num
                  ? currentRaw.toDouble()
                  : double.tryParse(currentRaw?.toString() ?? '') ?? 0;
              final update = {
                'balance': current - totalDeduction,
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
              final currentRaw = cashRows.first['balance'];
              final current = currentRaw is num
                  ? currentRaw.toDouble()
                  : double.tryParse(currentRaw?.toString() ?? '') ?? 0;
              final update = {
                'balance': current - totalDeduction,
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
            } else {
              final cashId = const Uuid().v4();
              final values = {
                'id': cashId,
                'organization_id': orgId,
                'name': 'Cash in Hand',
                'balance': -totalDeduction,
                'opening_balance': 0,
                'is_system': 1,
                'created_at': now,
                'updated_at': now,
              };
              await txn.insert('wallets', values);
              await SyncLogger.log(
                tableName: 'wallets',
                operation: 'insert',
                values: values,
                txn: txn,
                triggerSync: false,
              );
            }
          }
        }
        if (_selectedMode == PaymentMode.cheque) {
          final issueDateStr =
              _selectedChequeIssueDate?.toIso8601String().split('T').first ??
              DateTime.now().toIso8601String().split('T').first;
          final chequeValues = {
            'id': const Uuid().v4(),
            'transaction_id': transactionId,
            'cheque_number': _chequeNumberController.text.trim(),
            'cheque_type': 'issued',
            'deposited_bank_id': null,
            'issued_bank_id': _selectedChequeBankId,
            'issue_date': issueDateStr,
            'due_date': _selectedChequeDueDate
                ?.toIso8601String()
                .split('T')
                .first,
            'amount': paid,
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
                    'Cheque #$chequeNum of Rs. ${CurrencyFormatter.format(paid, withDecimals: true)} is due today. Bank opens at 10 AM.',
                scheduledDate: scheduledTime,
                payload: 'cheque_due_$chequeNum',
              );
            }
          }
        }
      });

      SyncLogger.triggerSync();

      if (!mounted) return;
      context.read<DashboardCubit>().loadDashboardData();
      context.read<TransactionCubit>().loadTransactions();
      context.read<InventoryCubit>().loadProducts();
      context.read<PartyCubit>().loadParties();
      context.read<WalletCubit>().loadWallets();
      context.read<BankCubit>().loadBanks();
      SnackBarUtils.success(
        context,
        AppLocalizations.of(context)!.salesReturnSaved,
      );
      context.router.pop();
    } catch (error) {
      if (!mounted) return;
      SnackBarUtils.error(
        context,
        '${AppLocalizations.of(context)!.failedToSaveSale}: $error',
      );
    }
  }

  String _paymentLabel(PaymentMode mode) {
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

  void _onOverallDiscountAmountChanged() {
    if (_isUpdatingOverallDiscount) return;
    if (_overallDiscountAmountController.text.trim().isEmpty) {
      _isUpdatingOverallDiscount = true;
      _overallDiscountPercentController.clear();
      _isUpdatingOverallDiscount = false;
      _updateVatTax();
      return;
    }
    _isUpdatingOverallDiscount = true;
    _updateOverallPercentFromAmount();
    _isUpdatingOverallDiscount = false;
    _updateVatTax();
  }

  void _onOverallDiscountPercentChanged() {
    if (_isUpdatingOverallDiscount) return;
    if (_overallDiscountPercentController.text.trim().isEmpty) {
      _isUpdatingOverallDiscount = true;
      _overallDiscountAmountController.clear();
      _isUpdatingOverallDiscount = false;
      _updateVatTax();
      _syncPaidWithTotal();
      return;
    }
    _isUpdatingOverallDiscount = true;
    _updateOverallAmountFromPercent();
    _isUpdatingOverallDiscount = false;
    _updateVatTax();
    _syncPaidWithTotal();
  }

  void _updateOverallPercentFromAmount() {
    if (_overallDiscountAmountController.text.trim().isEmpty) {
      _overallDiscountPercentController.clear();
      return;
    }
    final base = _subtotal;
    final amount = _overallDiscount;
    final percent = base > 0 ? (amount / base) * 100 : 0;
    _overallDiscountPercentController.text = percent.toStringAsFixed(2);
  }

  void _updateOverallAmountFromPercent() {
    if (_overallDiscountPercentController.text.trim().isEmpty) {
      _overallDiscountAmountController.clear();
      return;
    }
    final base = _subtotal;
    final percent =
        double.tryParse(_overallDiscountPercentController.text.trim()) ?? 0;
    final amount = (base * percent) / 100;
    _overallDiscountAmountController.text = amount.toStringAsFixed(2);
  }

  void _refreshOverallDiscountFromPercent() {
    if (_isUpdatingOverallDiscount) return;
    if (_overallDiscountPercentController.text.trim().isEmpty) {
      _overallDiscountAmountController.clear();
      _updateVatTax();
      return;
    }
    _isUpdatingOverallDiscount = true;
    _updateOverallAmountFromPercent();
    _isUpdatingOverallDiscount = false;
    _updateVatTax();
  }

  String _formatAmount(double value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
  }

  void _toggleVat(bool? value) {
    setState(() {
      _applyVat = value ?? false;
      _updateVatTax();
    });
  }

  void _updateVatTax() {
    if (!_applyVat) return;
    final taxable = (_subtotal - _overallDiscount).clamp(0, double.infinity);
    final vat = taxable * 0.13;
    _overallTaxController.text = vat.toStringAsFixed(2);
  }

  void _togglePartialPayment(bool value) {
    setState(() {
      _partialPayment = value;
      _syncPaidWithTotal();
    });
  }

  void _syncPaidWithTotal() {
    if (_partialPayment) {
      if (_paidAmount > _grandTotal) {
        _paidAmountController.text = _grandTotal.toStringAsFixed(2);
      }
    } else {
      _paidAmountController.text = _grandTotal.toStringAsFixed(2);
    }
  }
}

class _SalesReturnLine {
  _SalesReturnLine({
    required this.productId,
    required this.productName,
    required this.unitId,
    required this.unitLabel,
    required this.quantity,
    required this.price,
    this.discount,
    this.discountPercent = 0,
  });

  final String productId;
  final String productName;
  final String unitId;
  final String unitLabel;
  final double quantity;
  final double price;
  final double? discount;
  final double discountPercent;
}

class _ProductLineModal extends StatefulWidget {
  const _ProductLineModal({
    required this.products,
    required this.units,
    this.existing,
  });

  final List<ProductEntity> products;
  final List<UnitEntity> units;
  final _SalesReturnLine? existing;

  @override
  State<_ProductLineModal> createState() => _ProductLineModalState();
}

class _ProductLineModalState extends State<_ProductLineModal> {
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;
  late final TextEditingController _discountAmountController;
  late final TextEditingController _discountPercentController;
  String _productQuery = '';
  String? _selectedProductId;
  String? _selectedUnitId;
  List<String> _productUnitIds = [];
  Map<String, double> _unitSellingPrices = {};
  bool _showUnitError = false;
  bool _isUpdatingDiscount = false;

  final _quantityFocusNode = FocusNode();
  final _priceFocusNode = FocusNode();
  final _discountAmountFocusNode = FocusNode();
  final _discountPercentFocusNode = FocusNode();
  final _productFocusNode = FocusNode();
  final _unitFocusNode = FocusNode();

  bool _quantityFocused = false;
  bool _priceFocused = false;
  bool _discountAmountFocused = false;
  bool _discountPercentFocused = false;
  bool _productFocused = false;
  bool _unitFocused = false;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController(
      text: widget.existing?.quantity.toString(),
    );
    _priceController = TextEditingController(
      text: widget.existing?.price.toString(),
    );
    final hasExisting = widget.existing != null;
    final existingDiscount = widget.existing?.discount ?? 0;
    _discountAmountController = TextEditingController(
      text: hasExisting ? existingDiscount.toStringAsFixed(2) : '',
    );
    final base =
        (widget.existing?.quantity ?? 0) * (widget.existing?.price ?? 0);
    final percent = base > 0 ? (existingDiscount / base) * 100 : 0;
    _discountPercentController = TextEditingController(
      text: hasExisting ? percent.toStringAsFixed(2) : '',
    );
    _selectedProductId = widget.existing?.productId;
    _selectedUnitId = widget.existing?.unitId;
    if (_selectedProductId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadProductUnits(_selectedProductId!);
      });
    }
    _setupFocusNodes();
  }

  void _setupFocusNodes() {
    _quantityFocusNode.addListener(() {
      setState(() => _quantityFocused = _quantityFocusNode.hasFocus);
    });
    _priceFocusNode.addListener(() {
      setState(() => _priceFocused = _priceFocusNode.hasFocus);
    });
    _discountAmountFocusNode.addListener(() {
      setState(
        () => _discountAmountFocused = _discountAmountFocusNode.hasFocus,
      );
    });
    _discountPercentFocusNode.addListener(() {
      setState(() {
        _discountPercentFocused = _discountPercentFocusNode.hasFocus;
      });
    });
    _productFocusNode.addListener(() {
      setState(() => _productFocused = _productFocusNode.hasFocus);
    });
    _unitFocusNode.addListener(() {
      setState(() => _unitFocused = _unitFocusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _priceController.dispose();
    _discountAmountController.dispose();
    _discountPercentController.dispose();
    _quantityFocusNode.dispose();
    _priceFocusNode.dispose();
    _discountAmountFocusNode.dispose();
    _discountPercentFocusNode.dispose();
    _productFocusNode.dispose();
    _unitFocusNode.dispose();
    super.dispose();
  }

  ProductEntity? get _selectedProduct {
    if (_selectedProductId == null) return null;
    return widget.products.firstWhereOrNull(
      (product) => product.id == _selectedProductId,
    );
  }

  bool get _productNeedsUnit =>
      _selectedProduct?.type?.toLowerCase() == 'goods';

  List<UnitEntity> get _productUnits {
    if (_selectedProduct == null) return [];
    if (_productUnitIds.isEmpty) return [];
    return widget.units
        .where((unit) => _productUnitIds.contains(unit.id))
        .toList();
  }

  List<ProductEntity> get _filteredProducts {
    if (_productQuery.isEmpty) return widget.products;
    return widget.products.where((product) {
      return product.name.toLowerCase().contains(_productQuery.toLowerCase());
    }).toList();
  }

  String get _unitLabel {
    if (!_productNeedsUnit) return AppLocalizations.of(context)!.service;
    if (_selectedUnitId == null) return '';
    final unit =
        _productUnits.firstWhereOrNull((u) => u.id == _selectedUnitId) ??
        UnitEntity(id: '', name: AppLocalizations.of(context)!.unit);
    if (unit.shortName != null && unit.shortName!.isNotEmpty) {
      return '${unit.name} (${unit.shortName})';
    }
    return unit.name;
  }

  Future<void> _selectUnit() async {
    if (_productUnits.isEmpty) {
      SnackBarUtils.success(context, AppLocalizations.of(context)!.noUnitsYet);
      return;
    }

    String query = '';
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (modalContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            final filtered = _productUnits
                .where(
                  (unit) =>
                      unit.name.toLowerCase().contains(query.toLowerCase()) ||
                      (unit.shortName?.toLowerCase().contains(
                            query.toLowerCase(),
                          ) ??
                          false),
                )
                .toList();
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      focusNode: FocusNode(),
                      isFocused: false,
                      hintText:
                          '${AppLocalizations.of(context)!.search} ${AppLocalizations.of(context)!.units}',
                      controller: TextEditingController(text: query)
                        ..selection = TextSelection.fromPosition(
                          TextPosition(offset: query.length),
                        ),
                      iconData: const Icon(Icons.search),
                      onChanged: (value) {
                        query = value;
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
                                final unit = filtered[index];
                                return ListTile(
                                  title: Text(
                                    unit.shortName != null &&
                                            unit.shortName!.isNotEmpty
                                        ? '${unit.name} (${unit.shortName})'
                                        : unit.name,
                                  ),
                                  onTap: () =>
                                      Navigator.of(context).pop(unit.id),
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
    if (result != null) {
      setState(() {
        _selectedUnitId = result;
        _showUnitError = false;
        final unitPrice = _unitSellingPrices[result];
        if (unitPrice != null) {
          _priceController.text = unitPrice.toStringAsFixed(2);
        }
      });
    }
  }

  Future<void> _loadProductUnits(String productId) async {
    try {
      final rows = await DatabaseHelper.query(
        'product_units',
        where: 'product_id = ?',
        whereArgs: [productId],
      );
      final unitIds = rows
          .map((row) => row['unit_id']?.toString())
          .whereType<String>()
          .toList();
      final priceMap = <String, double>{};
      for (final row in rows) {
        final unitId = row['unit_id']?.toString();
        if (unitId == null || unitId.isEmpty) continue;
        final raw = row['selling_price'];
        if (raw is num) {
          priceMap[unitId] = raw.toDouble();
        } else if (raw != null) {
          priceMap[unitId] = double.tryParse(raw.toString()) ?? 0;
        }
      }
      setState(() {
        _productUnitIds = unitIds;
        _unitSellingPrices = priceMap;
      });
    } catch (_) {
      setState(() {
        _productUnitIds = [];
        _unitSellingPrices = {};
      });
    }
  }

  double get _enteredQuantity =>
      double.tryParse(_quantityController.text.trim()) ?? 0;

  double get _enteredPrice =>
      double.tryParse(_priceController.text.trim()) ?? 0;

  double get _lineBaseAmount => _enteredQuantity * _enteredPrice;
  double get _lineDiscount =>
      double.tryParse(_discountAmountController.text.trim()) ?? 0;
  double get _lineTotal =>
      (_lineBaseAmount - _lineDiscount).clamp(0, double.infinity);

  void _onLineDiscountAmountChanged(String value) {
    if (_isUpdatingDiscount || _lineBaseAmount <= 0) return;
    _isUpdatingDiscount = true;
    final amount = double.tryParse(value.trim()) ?? 0;
    final percent = (amount / _lineBaseAmount) * 100;
    _discountPercentController.text = percent.toStringAsFixed(2);
    _isUpdatingDiscount = false;
    setState(() {});
  }

  void _onLineDiscountPercentChanged(String value) {
    if (_isUpdatingDiscount || _lineBaseAmount <= 0) return;
    _isUpdatingDiscount = true;
    final percent = double.tryParse(value.trim()) ?? 0;
    final amount = (_lineBaseAmount * percent) / 100;
    _discountAmountController.text = amount.toStringAsFixed(2);
    _isUpdatingDiscount = false;
    setState(() {});
  }

  void _syncLineDiscountFromPercent() {
    if (_isUpdatingDiscount || _lineBaseAmount <= 0) return;
    _isUpdatingDiscount = true;
    final percent =
        double.tryParse(_discountPercentController.text.trim()) ?? 0;
    final amount = (_lineBaseAmount * percent) / 100;
    _discountAmountController.text = amount.toStringAsFixed(2);
    _isUpdatingDiscount = false;
    setState(() {});
  }

  void _save() {
    final product = _selectedProduct;
    final quantity = double.tryParse(_quantityController.text.trim()) ?? 0;
    final price = double.tryParse(_priceController.text.trim()) ?? 0;
    final discount =
        double.tryParse(_discountAmountController.text.trim()) ?? 0;
    final needsUnit = _productRequiresUnit(product);
    if (product == null ||
        quantity <= 0 ||
        price <= 0 ||
        (needsUnit && _selectedUnitId == null)) {
      if (needsUnit && _selectedUnitId == null) {
        setState(() => _showUnitError = true);
      }
      SnackBarUtils.warning(
        context,
        AppLocalizations.of(context)!.completeAllFields,
      );
      return;
    }
    final maxDiscount = quantity * price;
    if (discount < 0 || discount > maxDiscount) {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(
          context,
        )!.discountMustBeBetween(maxDiscount.toStringAsFixed(2)),
      );
      return;
    }
    final double discountPercent = maxDiscount > 0
        ? (discount / maxDiscount) * 100
        : 0;

    Navigator.of(context).pop(
      _SalesReturnLine(
        productId: product.id,
        productName: product.name,
        unitId: _productRequiresUnit(product) ? _selectedUnitId! : '',
        unitLabel: _productRequiresUnit(product)
            ? _unitLabel
            : AppLocalizations.of(context)!.service,
        quantity: quantity,
        price: price,
        discount: discount,
        discountPercent: discountPercent,
      ),
    );
  }

  bool _productRequiresUnit(ProductEntity? product) {
    return product?.type?.toLowerCase() == 'goods';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            12.height,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                AppLocalizations.of(context)!.productName.split(' ').first,
                style: AppStyles.text16PxSemiBold(context).textColor,
              ),
            ),
            8.height,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppTextField(
                focusNode: _productFocusNode,
                isFocused: _productFocused,
                hintText: AppLocalizations.of(context)!.searchProducts,
                controller: TextEditingController(text: _productQuery)
                  ..selection = TextSelection.fromPosition(
                    TextPosition(offset: _productQuery.length),
                  ),
                iconData: const Icon(Icons.search),
                onChanged: (value) => setState(() => _productQuery = value),
              ),
            ),
            12.height,
            Expanded(
              child: widget.products.isEmpty
                  ? Center(child: Text(AppLocalizations.of(context)!.noResults))
                  : ListView.builder(
                      itemCount: _filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = _filteredProducts[index];
                        final isSelected = product.id == _selectedProductId;
                        return ListTile(
                          title: Text(product.name),
                          subtitle: product.defaultSellingPrice != null
                              ? Text(
                                  AppLocalizations.of(context)!.defaultPrice(
                                    CurrencyFormatter.format(
                                      product.defaultSellingPrice!,
                                    ),
                                  ),
                                )
                              : null,
                          trailing: isSelected ? const Icon(Icons.check) : null,
                          onTap: () {
                            setState(() {
                              _selectedProductId = product.id;
                              _selectedUnitId = null;
                              _showUnitError = false;
                              if (product.defaultSellingPrice != null) {
                                _priceController.text = product
                                    .defaultSellingPrice!
                                    .toString();
                              }
                            });
                            _loadProductUnits(product.id);
                          },
                        );
                      },
                    ),
            ),

            // if(_productRequiresUnit(_selectedProduct))
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16),
            //   child: AppLabelledTextField(
            //     label: 'Unit',
            //     child: GestureDetector(
            //       onTap: _selectUnit,
            //       child: InputDecorator(
            //         decoration: InputDecoration(
            //           border: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(10),
            //           ),
            //           errorText: _selectedUnitId == null ? 'Required' : null,
            //         ),
            //         child: Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Expanded(
            //               child: Text(
            //                 _unitLabel.isEmpty ? 'Select unit' : _unitLabel,
            //                 overflow: TextOverflow.ellipsis,
            //                 style: AppStyles.text14PxRegular(context),
            //               ),
            //             ),
            //             const Icon(Icons.arrow_drop_down),
            //           ],
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            12.height,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: AppLabelledTextField(
                      label: AppLocalizations.of(context)!.quantity,
                      child: AppTextField(
                        focusNode: _quantityFocusNode,
                        isFocused: _quantityFocused,
                        hintText: '0',
                        controller: _quantityController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: (_) => _syncLineDiscountFromPercent(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppLabelledTextField(
                      label: AppLocalizations.of(context)!.price,
                      child: AppTextField(
                        focusNode: _priceFocusNode,
                        isFocused: _priceFocused,
                        hintText: '0',
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: (_) => _syncLineDiscountFromPercent(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_productNeedsUnit) ...[
              12.height,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AppLabelledTextField(
                  label: AppLocalizations.of(context)!.unit,
                  child: AppTextField(
                    focusNode: _unitFocusNode,
                    isFocused: _unitFocused,
                    hintText: AppLocalizations.of(context)!.unit,
                    controller: TextEditingController(
                      text: _unitLabel.isEmpty
                          ? AppLocalizations.of(context)!.selectUnit
                          : _unitLabel,
                    ),
                    enabled: false,
                    suffixIconData: Icons.arrow_drop_down,
                    onTap: _selectUnit,
                  ),
                ),
              ),
            ],
            12.height,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: AppLabelledTextField(
                      label: AppLocalizations.of(context)!.discountAmt,
                      child: AppTextField(
                        focusNode: _discountAmountFocusNode,
                        isFocused: _discountAmountFocused,
                        hintText: '0',
                        controller: _discountAmountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: _onLineDiscountAmountChanged,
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
                        controller: _discountPercentController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: _onLineDiscountPercentChanged,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            12.height,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Theme.of(context).dividerColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.subtotal,
                          style: AppStyles.text12PxRegular(
                            context,
                          ).copyWith(color: AppColors.textSecondary),
                        ),
                        Text(
                          'Rs. ${CurrencyFormatter.format(_lineBaseAmount, withDecimals: true)}',
                          style: AppStyles.text14PxSemiBold(context),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.total,
                          style: AppStyles.text12PxRegular(
                            context,
                          ).copyWith(color: AppColors.textSecondary),
                        ),
                        Text(
                          'Rs. ${CurrencyFormatter.format(_lineTotal, withDecimals: true)}',
                          style: AppStyles.text14PxSemiBold(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            16.height,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppButton(
                title: widget.existing == null
                    ? AppLocalizations.of(context)!.addProduct
                    : AppLocalizations.of(context)!.updateProduct,
                onPressed: _save,
              ),
            ),
            16.height,
          ],
        ),
      ),
    );
  }
}
