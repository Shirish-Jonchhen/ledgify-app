import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/src/app/presentation/widgets/app_date_picker.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_entity.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_state.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_state.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/databse_repositories/sync_logger.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_state.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_state.dart';
import 'package:uuid/uuid.dart';
import 'package:ledgify/src/core/services/local_notification_service.dart';

@RoutePage()
class QuickPosPage extends StatefulWidget {
  const QuickPosPage({super.key});

  @override
  State<QuickPosPage> createState() => _QuickPosPageState();
}

class _CartItem {
  final ProductEntity product;
  int quantity;

  _CartItem({required this.product, this.quantity = 1});

  double get totalPrice => (product.defaultSellingPrice ?? 0) * quantity;
}

enum PosPaymentMode { cash, bank, wallet, cheque }

class _QuickPosPageState extends State<QuickPosPage> {
  final List<_CartItem> _cart = [];
  String _searchQuery = '';
  PartyEntity? _selectedParty;
  bool _isCheckingOut = false;
  PosPaymentMode _paymentMode = PosPaymentMode.cash;
  bool _isSaving = false;

  // Additional Billing Fields
  final TextEditingController _additionalChargeController =
      TextEditingController(text: '0');
  final TextEditingController _serviceChargeController = TextEditingController(
    text: '0',
  );
  final TextEditingController _discountController = TextEditingController(
    text: '0',
  );
  bool _applyVat = false;

  // New Payment Fields
  String? _selectedBankId;
  String? _selectedWalletId;
  final TextEditingController _chequeNumberController = TextEditingController();
  final TextEditingController _chequeDateController = TextEditingController();
  final TextEditingController _chequeDueDateController =
      TextEditingController();
  DateTime _selectedChequeDate = DateTime.now();
  DateTime _selectedChequeDueDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _chequeDateController.text = DateHelper.format(
      context,
      _selectedChequeDate,
    );
    _chequeDueDateController.text = DateHelper.format(
      context,
      _selectedChequeDueDate,
    );
    context.read<InventoryCubit>().loadProducts();
    context.read<PartyCubit>().loadParties();
    context.read<BankCubit>().loadBanks();
    context.read<WalletCubit>().loadWallets();
  }

  @override
  void dispose() {
    _additionalChargeController.dispose();
    _serviceChargeController.dispose();
    _discountController.dispose();
    _chequeNumberController.dispose();
    _chequeDateController.dispose();
    _chequeDueDateController.dispose();
    super.dispose();
  }

  double get _itemsTotal => _cart.fold(0, (sum, item) => sum + item.totalPrice);
  double get _discount => double.tryParse(_discountController.text) ?? 0;
  double get _additionalCharge =>
      double.tryParse(_additionalChargeController.text) ?? 0;
  double get _serviceCharge =>
      double.tryParse(_serviceChargeController.text) ?? 0;
  double get _taxableAmount =>
      (_itemsTotal - _discount).clamp(0, double.infinity);
  double get _vatAmount => _applyVat ? (_taxableAmount * 0.13) : 0;
  double get _grandTotal =>
      _taxableAmount + _vatAmount + _additionalCharge + _serviceCharge;

  void _addToCart(ProductEntity product) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        _cart[index].quantity++;
      } else {
        _cart.add(_CartItem(product: product));
      }
    });
  }

  void _removeFromCart(ProductEntity product) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        if (_cart[index].quantity > 1) {
          _cart[index].quantity--;
        } else {
          _cart.removeAt(index);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return WillPopScope(
      onWillPop: () async {
        if (_isCheckingOut) {
          setState(() => _isCheckingOut = false);
          return false;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
            onPressed: () {
              if (_isCheckingOut) {
                setState(() => _isCheckingOut = false);
              } else {
                context.router.pop();
              }
            },
          ),
          title: Text(
            _isCheckingOut ? 'Confirm Billing' : 'Quick POS',
            style: AppStyles.text18PxSemiBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
        ),
        body: _isCheckingOut ? _buildCheckoutView() : _buildSelectionView(),
        bottomNavigationBar: _cart.isNotEmpty ? _buildStickyFooter() : null,
      ),
    );
  }

  Widget _buildSelectionView() {
    return Column(
      children: [
        _buildPartyHeader(),
        _buildSearchBar(),
        Expanded(child: _buildProductGrid()),
      ],
    );
  }

  Widget _buildCheckoutView() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Items Summary', style: AppStyles.text14PxSemiBold(context)),
        12.height,
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A2139) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
            ),
          ),
          child: Column(
            children: [
              ..._cart.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${item.product.name} x ${item.quantity}',
                        style: AppStyles.text12PxMedium(context),
                      ),
                      Text(
                        'Rs. ${CurrencyFormatter.format(item.totalPrice)}',
                        style: AppStyles.text12PxMedium(context),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              _buildBillRow('Subtotal', _itemsTotal),
            ],
          ),
        ),
        20.height,
        Text('Charges & Discounts', style: AppStyles.text14PxSemiBold(context)),
        12.height,
        _buildInputField(
          'Flat Discount',
          _discountController,
          Icons.discount_outlined,
        ),
        12.height,
        _buildInputField(
          'Additional Charges',
          _additionalChargeController,
          Icons.add_circle_outline,
        ),
        12.height,
        _buildInputField(
          'Service Charge',
          _serviceChargeController,
          Icons.room_service_outlined,
        ),
        12.height,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A2139) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 20,
                    color: AppColors.primaryBlue,
                  ),
                  12.width,
                  Text(
                    'Apply VAT (13%)',
                    style: AppStyles.text14PxMedium(context),
                  ),
                ],
              ),
              Switch(
                value: _applyVat,
                onChanged: (val) => setState(() => _applyVat = val),
                activeColor: AppColors.primaryBlue,
              ),
            ],
          ),
        ),
        24.height,
        Text('Payment Mode', style: AppStyles.text14PxSemiBold(context)),
        12.height,
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _paymentChip('Cash', PosPaymentMode.cash, Icons.money_rounded, 80),
            _paymentChip(
              'Bank',
              PosPaymentMode.bank,
              Icons.account_balance_rounded,
              80,
            ),
            _paymentChip(
              'Wallet',
              PosPaymentMode.wallet,
              Icons.wallet_rounded,
              80,
            ),
            _paymentChip(
              'Cheque',
              PosPaymentMode.cheque,
              Icons.payments_rounded,
              80,
            ),
          ],
        ),
        16.height,
        _buildPaymentDetails(),
        24.height,
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildBillRow('Gross Amount', _itemsTotal, isBold: false),
              _buildBillRow(
                'Discount',
                -_discount,
                isBold: false,
                color: Colors.red,
              ),
              if (_applyVat)
                _buildBillRow('VAT (13%)', _vatAmount, isBold: false),
              _buildBillRow(
                'Extra Charges',
                _additionalCharge + _serviceCharge,
                isBold: false,
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Net Payable', style: AppStyles.text18PxBold(context)),
                  Text(
                    'Rs. ${CurrencyFormatter.format(_grandTotal)}',
                    style: AppStyles.text18PxBold(
                      context,
                    ).copyWith(color: AppColors.primaryBlue),
                  ),
                ],
              ),
            ],
          ),
        ),
        30.height,
        AppButton(
          title: 'Confirm & Save Sale',
          isLoading: _isSaving ? true : false,
          onPressed: _isSaving ? null : () => _savePosSale(),
        ),
        100.height,
      ],
    );
  }

  Widget _buildPaymentDetails() {
    if (_paymentMode == PosPaymentMode.bank) {
      return _buildBankSelector();
    } else if (_paymentMode == PosPaymentMode.wallet) {
      return _buildWalletSelector();
    } else if (_paymentMode == PosPaymentMode.cheque) {
      return _buildChequeDetails();
    }
    return const SizedBox.shrink();
  }

  Widget _buildBankSelector() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocBuilder<BankCubit, BankState>(
      builder: (context, state) {
        final banks = state.banks;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Bank',
              style: AppStyles.text12PxMedium(
                context,
              ).copyWith(color: AppColors.textSecondary),
            ),
            8.height,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2139) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF293046)
                      : AppColors.borderLight,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedBankId,
                  isExpanded: true,
                  hint: Text(
                    'Select Bank',
                    style: AppStyles.text14PxMedium(context),
                  ),
                  dropdownColor: isDark
                      ? const Color(0xFF1A2139)
                      : Colors.white,
                  items: banks
                      .map(
                        (bank) => DropdownMenuItem(
                          value: bank.id,
                          child: Text(bank.name),
                        ),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => _selectedBankId = val),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWalletSelector() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocBuilder<WalletCubit, WalletState>(
      builder: (context, state) {
        final wallets = state.wallets;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Wallet',
              style: AppStyles.text12PxMedium(
                context,
              ).copyWith(color: AppColors.textSecondary),
            ),
            8.height,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2139) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF293046)
                      : AppColors.borderLight,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedWalletId,
                  isExpanded: true,
                  hint: Text(
                    'Select Wallet',
                    style: AppStyles.text14PxMedium(context),
                  ),
                  dropdownColor: isDark
                      ? const Color(0xFF1A2139)
                      : Colors.white,
                  items: wallets
                      .map(
                        (wallet) => DropdownMenuItem(
                          value: wallet.id,
                          child: Text(wallet.name),
                        ),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => _selectedWalletId = val),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildChequeDetails() {
    return Column(
      children: [
        _buildInputField(
          'Cheque Number',
          _chequeNumberController,
          Icons.numbers_rounded,
          isNumeric: false,
        ),
        12.height,
        _buildDatePicker('Issue Date', _chequeDateController),
        12.height,
        _buildDatePicker('Due Date', _chequeDueDateController),
      ],
    );
  }

  Widget _buildDatePicker(String label, TextEditingController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.text12PxMedium(
            context,
          ).copyWith(color: AppColors.textSecondary),
        ),
        8.height,
        InkWell(
          onTap: () async {
            DateTime initialSelection = (controller == _chequeDateController)
                ? _selectedChequeDate
                : _selectedChequeDueDate;
            final date = await showAppDatePicker(
              context: context,
              initialDate: initialSelection,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
              builder: (context, child) {
                return Theme(
                  data: isDark
                      ? ThemeData.dark().copyWith(
                          colorScheme: ColorScheme.dark(
                            primary: AppColors.primaryBlue,
                            onPrimary: Colors.white,
                            surface: const Color(0xFF1A2139),
                            onSurface: Colors.white,
                          ),
                        )
                      : ThemeData.light().copyWith(
                          colorScheme: ColorScheme.light(
                            primary: AppColors.primaryBlue,
                          ),
                        ),
                  child: child!,
                );
              },
            );
            if (date != null) {
              setState(() {
                if (controller == _chequeDateController) {
                  _selectedChequeDate = date;
                } else {
                  _selectedChequeDueDate = date;
                }
                controller.text = DateHelper.format(context, date);
              });
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A2139) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(controller.text, style: AppStyles.text14PxMedium(context)),
                Icon(
                  Icons.calendar_today_rounded,
                  size: 18,
                  color: AppColors.primaryBlue,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller,
    IconData icon, {
    bool isNumeric = true,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.text12PxMedium(context).copyWith(
            color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
          ),
        ),
        8.height,
        TextField(
          controller: controller,
          keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
          style: AppStyles.text14PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          onChanged: (val) => setState(() {}),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, size: 20, color: AppColors.primaryBlue),
            filled: true,
            fillColor: isDark ? const Color(0xFF1A2139) : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBillRow(
    String label,
    double amount, {
    bool isBold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold
                ? AppStyles.text14PxBold(context)
                : AppStyles.text14PxRegular(context),
          ),
          Text(
            'Rs. ${CurrencyFormatter.format(amount)}',
            style:
                (isBold
                        ? AppStyles.text14PxBold(context)
                        : AppStyles.text14PxMedium(context))
                    .copyWith(color: color),
          ),
        ],
      ),
    );
  }

  Widget _paymentChip(
    String label,
    PosPaymentMode mode,
    IconData icon,
    double width,
  ) {
    final isSelected = _paymentMode == mode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: () => setState(() => _paymentMode = mode),
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryBlue
              : (isDark ? const Color(0xFF1A2139) : Colors.white),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryBlue
                : (isDark ? const Color(0xFF293046) : AppColors.borderLight),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.primaryBlue,
              size: 20,
            ),
            4.height,
            Text(
              label,
              style: AppStyles.text10PxMedium(context).copyWith(
                color: isSelected
                    ? Colors.white
                    : (isDark ? Colors.white : AppColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStickyFooter() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_cart.length} Items',
                  style: AppStyles.text12PxRegular(
                    context,
                  ).copyWith(color: AppColors.textSecondary),
                ),
                Text(
                  'Rs. ${CurrencyFormatter.format(_grandTotal)}',
                  style: AppStyles.text20PxBold(
                    context,
                  ).copyWith(color: AppColors.primaryBlue),
                ),
              ],
            ),
            SizedBox(
              width: 160,
              child: AppButton(
                title: _isCheckingOut ? 'Finalize Bill' : 'Review Bill',
                onPressed: () {
                  if (_isCheckingOut) {
                    _savePosSale();
                  } else {
                    setState(() => _isCheckingOut = true);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _savePosSale() async {
    if (_isSaving) return;

    // Validation
    if (_cart.isEmpty) {
      SnackBarUtils.warning(context, 'Cart is empty');
      return;
    }
    if (_selectedParty == null) {
      SnackBarUtils.warning(context, 'Please select a party');
      return;
    }
    if (_paymentMode == PosPaymentMode.bank && _selectedBankId == null) {
      SnackBarUtils.error(context, 'Please select a bank');
      return;
    }
    if (_paymentMode == PosPaymentMode.wallet && _selectedWalletId == null) {
      SnackBarUtils.error(context, 'Please select a wallet');
      return;
    }
    if (_paymentMode == PosPaymentMode.cheque &&
        _chequeNumberController.text.isEmpty) {
      SnackBarUtils.error(context, 'Please enter cheque number');
      return;
    }

    setState(() => _isSaving = true);

    try {
      final now = DateTime.now().toIso8601String();
      final transactionId = const Uuid().v4();

      await DatabaseHelper.runTransaction((txn) async {
        // 1. Insert Transaction
        final txValues = {
          'id': transactionId,
          'party_id': _selectedParty!.id,
          'transaction_type': 'Sale',
          'amount': _grandTotal,
          'paid_amount': _grandTotal,
          'discount': _discount,
          'vat': _vatAmount,
          'additional_charge': _additionalCharge,
          'service_charge': _serviceCharge,
          'payment_mode': _paymentMode == PosPaymentMode.cash
              ? 'cash'
              : (_paymentMode == PosPaymentMode.bank
                    ? 'bank'
                    : (_paymentMode == PosPaymentMode.wallet
                          ? 'wallet'
                          : 'cheque')),
          'bank_id': _paymentMode == PosPaymentMode.bank
              ? _selectedBankId
              : null,
          'wallet_id': _paymentMode == PosPaymentMode.wallet
              ? _selectedWalletId
              : null,
          'notes': 'Quick POS Entry',
          'org_user_id': null,
          'transaction_date': now,
          'created_at': now,
          'updated_at': now,
        };
        await txn.insert('transactions', txValues);
        await SyncLogger.log(
          tableName: 'transactions',
          operation: 'insert',
          values: txValues,
          txn: txn,
          triggerSync: false,
        );

        // 2. Insert Line Items
        for (final item in _cart) {
          final lineId = const Uuid().v4();
          final lineValues = {
            'id': lineId,
            'transaction_id': transactionId,
            'product_id': item.product.id,
            'unit_id': null,
            'quantity': item.quantity,
            'factor': 1,
            'unit_price': item.product.defaultSellingPrice ?? 0,
            'total_price': item.totalPrice,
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

          // 3. Update Inventory Stock and Stock Ledger
          if (item.product.type?.toLowerCase() == 'goods') {
            final quantityDelta = -item.quantity.toDouble();

            // Stock Ledger
            final stockLedgerValues = {
              'id': const Uuid().v4(),
              'product_id': item.product.id,
              'transaction_id': transactionId,
              'quantity': quantityDelta,
              'created_at': now,
              'updated_at': now,
            };
            await txn.insert('stock_ledgers', stockLedgerValues);
            await SyncLogger.log(
              tableName: 'stock_ledgers',
              operation: 'insert',
              values: stockLedgerValues,
              txn: txn,
              triggerSync: false,
            );

            // Product Stock update
            final currentStockRaw = item.product.stock ?? 0;
            final newStock = currentStockRaw + quantityDelta;
            final productUpdate = {'stock': newStock, 'updated_at': now};
            await txn.update(
              'products',
              productUpdate,
              where: 'id = ?',
              whereArgs: [item.product.id],
            );
            await SyncLogger.log(
              tableName: 'products',
              operation: 'update',
              values: productUpdate,
              whereArgs: {'id': item.product.id},
              txn: txn,
              triggerSync: false,
            );
            if (newStock <= 5) {
              final notifId =
                  item.product.id.hashCode ^
                  DateTime.now().millisecondsSinceEpoch;
              LocalNotificationService().showImmediateNotification(
                id: (notifId % 100000).abs(),
                title: 'Low Stock Warning',
                body:
                    '${item.product.name} is running low on stock. Current balance: $newStock.',
              );
            }
          }
        }

        // 4. Update Bank/Cash Balance
        if (_paymentMode == PosPaymentMode.bank && _selectedBankId != null) {
          final banks = await txn.query(
            'banks',
            where: 'id = ?',
            whereArgs: [_selectedBankId],
          );
          if (banks.isNotEmpty) {
            final current =
                double.tryParse(banks.first['balance'].toString()) ?? 0;
            final update = {
              'balance': current + _grandTotal,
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
        } else if (_paymentMode == PosPaymentMode.wallet &&
            _selectedWalletId != null) {
          final wallets = await txn.query(
            'wallets',
            where: 'id = ?',
            whereArgs: [_selectedWalletId],
          );
          if (wallets.isNotEmpty) {
            final current =
                double.tryParse(wallets.first['balance'].toString()) ?? 0;
            final update = {
              'balance': current + _grandTotal,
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
        } else if (_paymentMode == PosPaymentMode.cash) {
          final wallets = await txn.query(
            'wallets',
            where: 'is_system = 1',
            limit: 1,
          );
          if (wallets.isNotEmpty) {
            final current =
                double.tryParse(wallets.first['balance'].toString()) ?? 0;
            final update = {
              'balance': current + _grandTotal,
              'updated_at': now,
            };
            await txn.update(
              'wallets',
              update,
              where: 'id = ?',
              whereArgs: [wallets.first['id']],
            );
            await SyncLogger.log(
              tableName: 'wallets',
              operation: 'update',
              values: update,
              whereArgs: {'id': wallets.first['id']},
              txn: txn,
              triggerSync: false,
            );
          }
        } else if (_paymentMode == PosPaymentMode.cheque) {
          final chequeValues = {
            'id': const Uuid().v4(),
            'transaction_id': transactionId,
            'cheque_number': _chequeNumberController.text.trim(),
            'cheque_type': 'received',
            'issue_date': _selectedChequeDate
                .toIso8601String()
                .split('T')
                .first,
            'due_date': _selectedChequeDueDate
                .toIso8601String()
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
        }
      });

      SyncLogger.triggerSync();

      if (!mounted) return;
      context.read<DashboardCubit>().loadDashboardData();
      context.read<TransactionCubit>().loadTransactions();
      context.read<InventoryCubit>().loadProducts();

      SnackBarUtils.success(context, 'POS Sale recorded successfully');
      context.router.pop();
    } catch (e) {
      SnackBarUtils.error(context, 'Error saving sale: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Widget _buildPartyHeader() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocBuilder<PartyCubit, PartyState>(
      builder: (context, state) {
        final parties = state is PartyStateSuccess
            ? state.parties.where((p) => !p.isSystem).toList()
            : <PartyEntity>[];
        if (_selectedParty == null && parties.isNotEmpty) {
          _selectedParty = parties.firstWhere(
            (p) =>
                p.name.toLowerCase().contains('walk-in') ||
                p.name.toLowerCase().contains('cash'),
            orElse: () => parties.first,
          );
        }

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A2139) : Colors.white,
            border: Border(
              bottom: BorderSide(
                color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
              ),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.person_outline_rounded,
                color: AppColors.primaryBlue,
                size: 20,
              ),
              10.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Customer',
                      style: AppStyles.text10PxRegular(context).copyWith(
                        color: isDark
                            ? const Color(0xFF8C93A3)
                            : AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      _selectedParty?.name ?? 'Select Customer',
                      style: AppStyles.text14PxMedium(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => _showPartyPicker(parties),
                child: Text(
                  'Change',
                  style: AppStyles.text12PxSemiBold(
                    context,
                  ).copyWith(color: AppColors.primaryBlue),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showPartyPicker(List<PartyEntity> parties) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Select Customer', style: AppStyles.text16PxSemiBold(context)),
            20.height,
            Expanded(
              child: ListView.builder(
                itemCount: parties.length,
                itemBuilder: (context, index) {
                  final party = parties[index];
                  return ListTile(
                    title: Text(party.name),
                    onTap: () {
                      setState(() => _selectedParty = party);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: (val) => setState(() => _searchQuery = val),
        decoration: InputDecoration(
          hintText: 'Search products...',
          prefixIcon: const Icon(Icons.search_rounded),
          filled: true,
          fillColor: isDark ? const Color(0xFF1A2139) : Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    return BlocBuilder<InventoryCubit, InventoryState>(
      builder: (context, state) {
        if (state is InventoryStateSuccess) {
          final products = state.products
              .where(
                (p) =>
                    p.name.toLowerCase().contains(_searchQuery.toLowerCase()),
              )
              .toList();
          if (products.isEmpty) {
            return Center(
              child: Text(
                'No products found',
                style: AppStyles.text14PxRegular(context),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) => _buildProductCard(products[index]),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildProductCard(ProductEntity product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cartItem = _cart.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => _CartItem(product: product, quantity: 0),
    );

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: cartItem.quantity > 0
              ? AppColors.primaryBlue
              : (isDark ? const Color(0xFF293046) : AppColors.borderLight),
          width: cartItem.quantity > 0 ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: () => _addToCart(product),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.05),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(14),
                  ),
                ),
                child: Icon(
                  Icons.inventory_2_outlined,
                  size: 40,
                  color: AppColors.primaryBlue,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.text14PxSemiBold(context).copyWith(
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  4.height,
                  Text(
                    'Rs. ${CurrencyFormatter.format(product.defaultSellingPrice ?? 0)}',
                    style: AppStyles.text12PxMedium(
                      context,
                    ).copyWith(color: AppColors.neonGreen),
                  ),
                ],
              ),
            ),
            if (cartItem.quantity > 0)
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _quantityBtn(Icons.remove, () => _removeFromCart(product)),
                    Text(
                      '${cartItem.quantity}',
                      style: AppStyles.text14PxBold(context),
                    ),
                    _quantityBtn(Icons.add, () => _addToCart(product)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _quantityBtn(IconData icon, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF293046) : const Color(0xFFF1F3F7),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: AppColors.primaryBlue),
      ),
    );
  }
}
