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
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/wallet/domain/entities/wallet_entity.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/add_wallet_cubit/add_wallet_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/add_wallet_cubit/add_wallet_state.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:uuid/uuid.dart';

@RoutePage()
class AddWalletPage extends StatefulWidget {
  const AddWalletPage({super.key, this.wallet});

  final WalletEntity? wallet;

  @override
  State<AddWalletPage> createState() => _AddWalletPageState();
}

class _AddWalletPageState extends State<AddWalletPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _balanceController = TextEditingController();

  bool get _isEditing => widget.wallet != null;

  String get _pageTitle => _isEditing ? 'Edit Wallet' : 'Add Wallet';
  String get _buttonLabel => _isEditing ? 'Update Wallet' : 'Save Wallet';

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _nameController.text = widget.wallet?.name ?? '';
      _balanceController.text = widget.wallet?.openingBalance.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) {
      SnackBarUtils.warning(context, 'Please complete all fields');
      return;
    }

    final organizationId =
        widget.wallet?.organizationId ?? await StorageHelper.getCompanyId;

    if (_isEditing) {
      final updated = widget.wallet!.copyWith(
        name: _nameController.text.trim(),
        organizationId: organizationId,
      );
      context.read<AddWalletCubit>().updateWallet(updated);
      return;
    }

    final openingBalance = double.tryParse(_balanceController.text.trim()) ?? 0;
    final wallet = WalletEntity(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      balance: openingBalance,
      openingBalance: openingBalance,
      organizationId: organizationId,
    );

    context.read<AddWalletCubit>().addWallet(wallet);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocProvider(
      create: (_) => getIt<AddWalletCubit>(),
      child: BlocListener<AddWalletCubit, AddWalletState>(
        listener: (context, state) {
          if (state.status == AddWalletStatus.success) {
            context.read<WalletCubit>().loadWallets();
            context.read<DashboardCubit>().loadDashboardData();
            context.router.pop();
          } else if (state.status == AddWalletStatus.failure &&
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
                    label: 'Wallet Name',
                    child: TextFormField(
                      controller: _nameController,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                      decoration: _inputDecoration('Enter wallet name', isDark),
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
                  BlocBuilder<AddWalletCubit, AddWalletState>(
                    builder: (context, state) {
                      final isLoading = state.status == AddWalletStatus.loading;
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
