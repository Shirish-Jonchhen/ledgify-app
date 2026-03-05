import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/src/app/presentation/widgets/app_date_picker.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:collection/collection.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_state.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_state.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_state.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_filter.dart';

class TransactionFilterSheet extends StatefulWidget {
  final TransactionFilter initialFilter;
  final TransactionFilter baseFilter;
  final Function(TransactionFilter) onApply;
  final bool isDark;

  const TransactionFilterSheet({
    super.key,
    required this.initialFilter,
    this.baseFilter = const TransactionFilter(),
    required this.onApply,
    required this.isDark,
  });

  @override
  State<TransactionFilterSheet> createState() => _TransactionFilterSheetState();
}

class _TransactionFilterSheetState extends State<TransactionFilterSheet> {
  late TransactionFilter _tempFilter;
  late TextEditingController _minAmountController;
  late TextEditingController _maxAmountController;
  late FocusNode _minFocusNode;
  late FocusNode _maxFocusNode;
  bool _minFocused = false;
  bool _maxFocused = false;

  @override
  void initState() {
    super.initState();
    _tempFilter = widget.initialFilter;
    _minAmountController = TextEditingController(
      text: _tempFilter.minAmount?.toString() ?? '',
    );
    _maxAmountController = TextEditingController(
      text: _tempFilter.maxAmount?.toString() ?? '',
    );
    _minFocusNode = FocusNode();
    _maxFocusNode = FocusNode();

    _minFocusNode.addListener(() {
      setState(() => _minFocused = _minFocusNode.hasFocus);
    });
    _maxFocusNode.addListener(() {
      setState(() => _maxFocused = _maxFocusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _minAmountController.dispose();
    _maxAmountController.dispose();
    _minFocusNode.dispose();
    _maxFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: widget.isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(),
          16.height,
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(
                    AppLocalizations.of(context)!.transactionTypes,
                  ),
                  _buildTypeChips(),
                  20.height,
                  _buildSectionTitle(
                    AppLocalizations.of(context)!.paymentMethod,
                  ),
                  _buildPaymentMethodSection(),
                  20.height,
                  _buildSectionTitle(
                    AppLocalizations.of(context)!.paymentStatus,
                  ),
                  _buildStatusChips(),
                  20.height,
                  _buildSectionTitle(AppLocalizations.of(context)!.dateRange),
                  _buildDatePresets(),
                  12.height,
                  _buildCustomDateRange(),
                  20.height,
                  _buildSectionTitle(AppLocalizations.of(context)!.party),
                  _buildPartySelector(),
                  20.height,
                  _buildSectionTitle(AppLocalizations.of(context)!.amountRange),
                  _buildAmountInputs(),
                  30.height,
                ],
              ),
            ),
          ),
          16.height,
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppLocalizations.of(context)!.filterTransactions,
          style: AppStyles.text18PxBold(context).copyWith(
            color: widget.isDark ? Colors.white : AppColors.textPrimary,
          ),
        ),
        TextButton(
          onPressed: () {
            setState(() => _tempFilter = widget.baseFilter);
          },
          child: Text(
            AppLocalizations.of(context)!.resetAll,
            style: const TextStyle(color: AppColors.neonRed),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: AppStyles.text14PxSemiBold(context).copyWith(
          color: widget.isDark ? Colors.white70 : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildTypeChips() {
    final l10n = AppLocalizations.of(context)!;
    final types = ['Sale', 'Purchase', 'Expense', 'Receive In', 'Payout'];
    final typeLabels = {
      'Sale': l10n.sale,
      'Purchase': l10n.purchase,
      'Expense': l10n.expenses,
      'Receive In': l10n.receiveIn,
      'Payout': l10n.payout,
    };
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: types.map((type) {
        final isSelected =
            _tempFilter.transactionTypes?.contains(type) ?? false;
        return FilterChip(
          label: Text(typeLabels[type] ?? type),
          selected: isSelected,
          onSelected: (val) {
            final current = List<String>.from(
              _tempFilter.transactionTypes ?? [],
            );
            if (val) {
              current.add(type);
            } else {
              current.remove(type);
            }
            setState(
              () =>
                  _tempFilter = _tempFilter.copyWith(transactionTypes: current),
            );
          },
          selectedColor: AppColors.primaryBlue.withOpacity(0.2),
          checkmarkColor: AppColors.primaryBlue,
        );
      }).toList(),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSubSectionTitle(AppLocalizations.of(context)!.general),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['cash', 'cheque'].map((mode) {
            final isSelected =
                _tempFilter.paymentModes?.contains(mode) ?? false;
            return FilterChip(
              label: Text(mode.toUpperCase()),
              selected: isSelected,
              onSelected: (val) {
                final current = List<String>.from(
                  _tempFilter.paymentModes ?? [],
                );
                if (val) {
                  current.add(mode);
                } else {
                  current.remove(mode);
                }
                setState(
                  () =>
                      _tempFilter = _tempFilter.copyWith(paymentModes: current),
                );
              },
              selectedColor: AppColors.primaryBlue.withOpacity(0.2),
              checkmarkColor: AppColors.primaryBlue,
            );
          }).toList(),
        ),
        12.height,
        _buildSubSectionTitle(AppLocalizations.of(context)!.banks),
        BlocBuilder<BankCubit, BankState>(
          builder: (context, state) {
            final banks = state.status == BankStatus.success ? state.banks : [];
            if (banks.isEmpty) {
              return Text(
                'No banks found',
                style: AppStyles.text12PxRegular(context),
              );
            }
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: banks.map((bank) {
                final isSelected =
                    _tempFilter.bankIds?.contains(bank.id) ?? false;
                return FilterChip(
                  label: Text(bank.shortName ?? bank.name),
                  selected: isSelected,
                  onSelected: (val) {
                    final current = List<String>.from(
                      _tempFilter.bankIds ?? [],
                    );
                    if (val) {
                      current.add(bank.id);
                    } else {
                      current.remove(bank.id);
                    }
                    setState(
                      () =>
                          _tempFilter = _tempFilter.copyWith(bankIds: current),
                    );
                  },
                  selectedColor: AppColors.primaryBlue.withOpacity(0.2),
                  checkmarkColor: AppColors.primaryBlue,
                );
              }).toList(),
            );
          },
        ),
        12.height,
        _buildSubSectionTitle(AppLocalizations.of(context)!.wallets),
        BlocBuilder<WalletCubit, WalletState>(
          builder: (context, state) {
            final wallets = state.status == WalletStatus.success
                ? state.wallets
                : [];
            if (wallets.isEmpty) {
              return Text(
                AppLocalizations.of(context)!.noWalletsFound,
                style: AppStyles.text12PxRegular(context),
              );
            }
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: wallets.map((wallet) {
                final isSelected =
                    _tempFilter.walletIds?.contains(wallet.id) ?? false;
                return FilterChip(
                  label: Text(wallet.name),
                  selected: isSelected,
                  onSelected: (val) {
                    final current = List<String>.from(
                      _tempFilter.walletIds ?? [],
                    );
                    if (val) {
                      current.add(wallet.id);
                    } else {
                      current.remove(wallet.id);
                    }
                    setState(
                      () => _tempFilter = _tempFilter.copyWith(
                        walletIds: current,
                      ),
                    );
                  },
                  selectedColor: AppColors.primaryBlue.withOpacity(0.2),
                  checkmarkColor: AppColors.primaryBlue,
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSubSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: AppStyles.text12PxMedium(context).copyWith(
          color: widget.isDark ? Colors.white60 : AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildStatusChips() {
    return Row(
      children: [
        _buildStatusChip(AppLocalizations.of(context)!.fullyPaid, true),
        8.width,
        _buildStatusChip(AppLocalizations.of(context)!.pending, false),
      ],
    );
  }

  Widget _buildStatusChip(String label, bool isFullyPaid) {
    final isSelected = _tempFilter.isFullyPaid == isFullyPaid;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (val) {
        setState(
          () => _tempFilter = _tempFilter.copyWith(
            isFullyPaid: val ? isFullyPaid : null,
          ),
        );
      },
    );
  }

  Widget _buildDatePresets() {
    final l10n = AppLocalizations.of(context)!;
    final presetKeys = [
      'Today',
      'Yesterday',
      'This Week',
      'This Month',
      'Custom',
    ];
    final presetLabels = {
      'Today': l10n.today,
      'Yesterday': l10n.yesterday,
      'This Week': l10n.thisWeek,
      'This Month': l10n.thisMonth,
      'Custom': l10n.custom,
    };
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: presetKeys.map((preset) {
        final isSelected = _tempFilter.dateRangePreset == preset;
        return ChoiceChip(
          label: Text(presetLabels[preset] ?? preset),
          selected: isSelected,
          onSelected: (val) {
            if (!val) return;
            DateTime? start, end;
            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day);

            if (preset == 'Today') {
              start = today;
              end = today.add(
                const Duration(hours: 23, minutes: 59, seconds: 59),
              );
            } else if (preset == 'Yesterday') {
              start = today.subtract(const Duration(days: 1));
              end = start.add(
                const Duration(hours: 23, minutes: 59, seconds: 59),
              );
            } else if (preset == 'This Week') {
              start = today.subtract(Duration(days: today.weekday - 1));
              end = now;
            } else if (preset == 'This Month') {
              start = DateTime(now.year, now.month, 1);
              end = now;
            }

            setState(
              () => _tempFilter = _tempFilter.copyWith(
                dateRangePreset: preset,
                startDate: start,
                endDate: end,
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildCustomDateRange() {
    return Row(
      children: [
        Expanded(
          child: _buildDatePickerField(
            AppLocalizations.of(context)!.from,
            _tempFilter.startDate != null
                ? DateHelper.format(context, _tempFilter.startDate!)
                : AppLocalizations.of(context)!.select,
            () => _pickDate(true),
          ),
        ),
        12.width,
        Expanded(
          child: _buildDatePickerField(
            AppLocalizations.of(context)!.to,
            _tempFilter.endDate != null
                ? DateHelper.format(context, _tempFilter.endDate!)
                : AppLocalizations.of(context)!.select,
            () => _pickDate(false),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePickerField(
    String label,
    String value,
    VoidCallback onTap, {
    IconData suffixIconData = Icons.calendar_today_rounded,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.text12PxRegular(context)),
        4.height,
        AppTextField(
          focusNode: FocusNode(),
          isFocused: false,
          hintText: label,
          controller: TextEditingController(text: value),
          enabled: false,
          suffixIconData: suffixIconData,
          onTap: onTap,
        ),
      ],
    );
  }

  Future<void> _pickDate(bool isStart) async {
    final picked = await showAppDatePicker(
      context: context,
      initialDate:
          (isStart ? _tempFilter.startDate : _tempFilter.endDate) ??
          DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(
        () => _tempFilter = isStart
            ? _tempFilter.copyWith(startDate: picked)
            : _tempFilter.copyWith(
                endDate: DateTime(
                  picked.year,
                  picked.month,
                  picked.day,
                  23,
                  59,
                  59,
                ),
              ),
      );
    }
  }

  Widget _buildPartySelector() {
    return BlocBuilder<PartyCubit, PartyState>(
      builder: (context, state) {
        String? partyName;
        if (state is PartyStateSuccess && _tempFilter.partyId != null) {
          final party = state.parties.firstWhereOrNull(
            (p) => p.id == _tempFilter.partyId,
          );
          partyName = party?.name;
        }

        return Row(
          children: [
            Expanded(
              child: _buildDatePickerField(
                AppLocalizations.of(context)!.targetParty,
                partyName ??
                    (state is PartyStateLoading
                        ? AppLocalizations.of(context)!.loading
                        : (state is PartyStateFailure
                              ? AppLocalizations.of(context)!.errorLoading
                              : AppLocalizations.of(context)!.selectParty)),
                () async {
                  if (state is PartyStateSuccess) {
                    final selected = await _showEntityPicker<PartyEntity>(
                      items: state.parties,
                      query: '',
                      labelSelector: (p) => p.name,
                      subtitleSelector: (p) => p.phoneNumber ?? '',
                      title: AppLocalizations.of(context)!.selectParty,
                    );
                    if (selected != null) {
                      setState(
                        () => _tempFilter = _tempFilter.copyWith(
                          partyId: selected.id,
                        ),
                      );
                    }
                  } else if (state is PartyStateFailure ||
                      state is PartyStateInitial) {
                    context.read<PartyCubit>().loadParties();
                  }
                },
                suffixIconData: Icons.person_search,
              ),
            ),
            if (_tempFilter.partyId != null) ...[
              8.width,
              IconButton(
                onPressed: () => setState(
                  () => _tempFilter = _tempFilter.copyWith(partyId: null),
                ),
                icon: const Icon(Icons.clear_rounded, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ],
        );
      },
    );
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
                    8.height,
                    AppTextField(
                      focusNode: FocusNode(),
                      isFocused: false,
                      hintText: AppLocalizations.of(context)!.searchEllipsis,
                      controller: TextEditingController(text: search)
                        ..selection = TextSelection.fromPosition(
                          TextPosition(offset: search.length),
                        ),
                      iconData: const Icon(Icons.search),
                      onChanged: (v) => setState(() => search = v),
                    ),
                    12.height,
                    Expanded(
                      child: ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, index) {
                          final item = filtered.elementAt(index);
                          return ListTile(
                            title: Text(labelSelector(item)),
                            subtitle: Text(subtitleSelector(item)),
                            onTap: () => Navigator.pop(modalContext, item),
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

  Widget _buildAmountInputs() {
    return Row(
      children: [
        Expanded(
          child: AppTextField(
            focusNode: _minFocusNode,
            isFocused: _minFocused,
            hintText: AppLocalizations.of(context)!.minAmount,
            controller: _minAmountController,
            keyboardType: TextInputType.number,
            onChanged: (val) => setState(
              () => _tempFilter = _tempFilter.copyWith(
                minAmount: double.tryParse(val),
              ),
            ),
          ),
        ),
        12.width,
        Expanded(
          child: AppTextField(
            focusNode: _maxFocusNode,
            isFocused: _maxFocused,
            hintText: AppLocalizations.of(context)!.maxAmount,
            controller: _maxAmountController,
            keyboardType: TextInputType.number,
            onChanged: (val) => setState(
              () => _tempFilter = _tempFilter.copyWith(
                maxAmount: double.tryParse(val),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
        ),
        12.width,
        Expanded(
          child: AppButton(
            title: AppLocalizations.of(context)!.applyFilters,
            onPressed: () {
              widget.onApply(_tempFilter);
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }
}
