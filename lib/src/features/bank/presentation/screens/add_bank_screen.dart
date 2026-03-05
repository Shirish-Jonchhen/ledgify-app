import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/features/bank/domain/entities/bank_entity.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/add_bank_cubit/add_bank_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/add_bank_cubit/add_bank_state.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:uuid/uuid.dart';

@RoutePage()
class AddBankPage extends StatefulWidget {
  const AddBankPage({super.key, this.bank});

  final BankEntity? bank;

  @override
  State<AddBankPage> createState() => _AddBankPageState();
}

class _AddBankPageState extends State<AddBankPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _accountController = TextEditingController();
  final _shortNameController = TextEditingController();
  final _accountNameController = TextEditingController();
  final _balanceController = TextEditingController();
  bool get _isEditing => widget.bank != null;
  String get _pageTitle => _isEditing ? 'Edit Bank' : 'Add Bank';
  String get _buttonLabel => _isEditing ? 'Update Bank' : 'Save Bank';

  @override
  void dispose() {
    _nameController.dispose();
    _accountController.dispose();
    _shortNameController.dispose();
    _accountNameController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _nameController.text = widget.bank?.name ?? '';
      _shortNameController.text = widget.bank?.shortName ?? '';
      _accountNameController.text = widget.bank?.accountName ?? '';
      _accountController.text = widget.bank?.accountNumber ?? '';
      _balanceController.text = widget.bank?.openingBalance.toString() ?? '';
    }
  }

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      SnackBarUtils.warning(context, 'Please complete all fields');
      return;
    }

    final organizationId =
        widget.bank?.organizationId ?? await StorageHelper.getCompanyId;

    if (_isEditing) {
      final updatedBank = widget.bank!.copyWith(
        name: _nameController.text.trim(),
        shortName: _shortNameController.text.trim(),
        accountName: _accountNameController.text.trim(),
        accountNumber: _accountController.text.trim(),
        organizationId: organizationId,
      );
      context.read<AddBankCubit>().updateBank(updatedBank);
      return;
    }

    final openingBalance = double.tryParse(_balanceController.text.trim()) ?? 0;
    final bank = BankEntity(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      shortName: _shortNameController.text.trim(),
      accountName: _accountNameController.text.trim(),
      accountNumber: _accountController.text.trim(),
      balance: openingBalance,
      openingBalance: openingBalance,
      organizationId: organizationId,
    );

    context.read<AddBankCubit>().addBank(bank);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocProvider(
      create: (_) => getIt<AddBankCubit>(),
      child: BlocListener<AddBankCubit, AddBankState>(
        listener: (context, state) {
          if (state.status == AddBankStatus.success) {
            print("Bank Added Successfully");
            context.read<BankCubit>().loadBanks();
            context.read<DashboardCubit>().loadDashboardData();
            context.router.pop();
          } else if (state.status == AddBankStatus.failure &&
              state.message != null) {
            SnackBarUtils.error(context, state.message!);
          }
        },
        child: Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            iconTheme: IconThemeData(
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
            title: Text(
              _pageTitle,
              style: AppStyles.text18PxSemiBold(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
          ),
          body: Padding(
            padding: 16.padAll,
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  AppLabelledTextField(
                    label: 'Bank Name',
                    child: TextFormField(
                      controller: _nameController,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      decoration: _inputDecoration('Enter bank name', isDark),
                      validator: (value) {
                        if ((value ?? '').isEmpty) return 'Required';
                        return null;
                      },
                    ),
                  ),
                  12.height,
                  AppLabelledTextField(
                    label: 'Short Name',
                    child: TextFormField(
                      controller: _shortNameController,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      decoration: _inputDecoration('Enter short name', isDark),
                      validator: (value) {
                        if ((value ?? '').isEmpty) return 'Required';
                        return null;
                      },
                    ),
                  ),
                  12.height,
                  AppLabelledTextField(
                    label: 'Account Name',
                    child: TextFormField(
                      controller: _accountNameController,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      decoration: _inputDecoration(
                        'Enter account name',
                        isDark,
                      ),
                      validator: (value) {
                        if ((value ?? '').isEmpty) return 'Required';
                        return null;
                      },
                    ),
                  ),
                  12.height,
                  AppLabelledTextField(
                    label: 'Account Number',
                    child: TextFormField(
                      controller: _accountController,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      decoration: _inputDecoration(
                        'Enter account number',
                        isDark,
                      ),
                      validator: (value) {
                        if ((value ?? '').isEmpty) return 'Required';
                        return null;
                      },
                    ),
                  ),
                  12.height,
                  AppLabelledTextField(
                    label: 'Opening Balance',
                    child: TextFormField(
                      controller: _balanceController,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      decoration: _inputDecoration('0.00', isDark),
                      keyboardType: TextInputType.number,
                      enabled: !_isEditing,
                      validator: (value) {
                        if ((value ?? '').isEmpty) return 'Required';
                        return null;
                      },
                    ),
                  ),
                  24.height,
                  BlocBuilder<AddBankCubit, AddBankState>(
                    builder: (context, state) {
                      final isLoading = state.status == AddBankStatus.loading;
                      return AppButton(
                        title: isLoading ? 'Saving...' : _buttonLabel,
                        onPressed: isLoading ? null : () => _submit(context),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, bool isDark) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppStyles.text14PxRegular(context).copyWith(
        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      ),
      filled: true,
      fillColor: isDark ? AppColors.darkSurfaceLight : const Color(0xFFF6F8FC),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
      ),
    );
  }
}
