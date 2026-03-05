import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/features/home/parties/domain/entities/party_entity.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/add_party_cubit/add_party_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/add_party_cubit/add_party_state.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:uuid/uuid.dart';

class AddPartyPage extends StatefulWidget {
  const AddPartyPage({super.key, this.party});

  final PartyEntity? party;

  @override
  State<AddPartyPage> createState() => _AddPartyPageState();
}

class _AddPartyPageState extends State<AddPartyPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _taxController = TextEditingController();
  final _balanceController = TextEditingController();
  bool _isCredit = true;
  String _initials = '';

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _taxController.dispose();
    _balanceController.dispose();
    _addPartyCubit.close();
    super.dispose();
  }

  late final AddPartyCubit _addPartyCubit;
  late final bool _isEditing;
  PartyEntity? get _existingParty => widget.party;

  @override
  void initState() {
    super.initState();
    _addPartyCubit = getIt<AddPartyCubit>();
    _isEditing = _existingParty != null;
    if (_isEditing) {
      final party = _existingParty!;
      _nameController.text = party.name;
      _phoneController.text = party.phoneNumber ?? '';
      _addressController.text = party.address ?? '';
      _taxController.text = party.taxInfo ?? '';
      _isCredit = party.balance >= 0;
      _balanceController.text = party.openingBalance.abs().toString();
      _initials = _initialsForName(party.name);
    } else {
      _balanceController.text = '';
    }
    _nameController.addListener(_updateInitials);
    _balanceController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocProvider<AddPartyCubit>.value(
      value: _addPartyCubit,
      child: BlocListener<AddPartyCubit, AddPartyState>(
        listener: (context, state) {
          state.maybeWhen(
            success: () => Navigator.of(context).pop(true),
            failure: (message) => SnackBarUtils.show(context, message),
            orElse: () {},
          );
        },
        child: Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            centerTitle: false,
            title: Text(
              _isEditing
                  ? AppLocalizations.of(context)!.editParty
                  : AppLocalizations.of(context)!.addParty,
              style: AppStyles.text20PxSemiBold(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            iconTheme: IconThemeData(
              color: isDark ? Colors.white : AppColors.textPrimary,
            ),
          ),
          body: Padding(
            padding: 20.padAll,
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 48,
                      backgroundColor: _avatarColor().withOpacity(0.15),
                      child: Text(
                        _initials.isEmpty ? '?' : _initials,
                        style: AppStyles.text24PxBold(
                          context,
                        ).copyWith(color: _avatarColor()),
                      ),
                    ),
                  ),
                  24.height,
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.partyName,
                    child: _buildTextField(
                      controller: _nameController,
                      label: AppLocalizations.of(context)!.partyName,
                      validator: _validateName,
                      icon: Icons.person_outline_rounded,
                    ),
                  ),
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.phoneNumber,
                    child: _buildTextField(
                      controller: _phoneController,
                      label: AppLocalizations.of(context)!.phoneNumber,
                      keyboardType: TextInputType.phone,
                      validator: _validatePhone,
                      icon: Icons.phone_outlined,
                    ),
                  ),
                  16.height,
                  if (_isEditing) ...[
                    _buildAdditionalInfoSection(context),
                    24.height,
                  ] else ...[
                    _buildTabSection(context),
                    24.height,
                  ],
                  BlocBuilder<AddPartyCubit, AddPartyState>(
                    builder: (context, state) {
                      final isLoading = state is AddPartyStateLoading;
                      return AppButton(
                        title: isLoading
                            ? AppLocalizations.of(context)!.saving
                            : _isEditing
                            ? AppLocalizations.of(context)!.updateParty
                            : AppLocalizations.of(context)!.saveParty,
                        onPressed: isLoading ? null : _onSubmit,
                      );
                    },
                  ),
                  BlocListener<AddPartyCubit, AddPartyState>(
                    listener: (context, state) {
                      if (state is AddPartyStateSuccess) {
                        context.read<PartyCubit>().loadParties();
                        context.read<DashboardCubit>().loadDashboardData();
                      }
                    },
                    child: Container(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabSection(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            TabBar(
              labelColor: AppColors.primaryBlue,
              unselectedLabelColor: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
              indicatorColor: AppColors.primaryBlue,
              labelStyle: AppStyles.text14PxSemiBold(context),
              tabs: [
                Tab(text: AppLocalizations.of(context)!.creditInfo),
                Tab(text: AppLocalizations.of(context)!.additionalInfo),
              ],
            ),
            SizedBox(
              height: 320,
              child: TabBarView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppLabelledTextField(
                          label: AppLocalizations.of(context)!.openingBalance,
                          child: _buildTextField(
                            controller: _balanceController,
                            label: '0.00',
                            keyboardType: TextInputType.number,
                            validator: _validateBalance,
                            hintText: '0.00',
                            icon: Icons.account_balance_wallet_outlined,
                          ),
                        ),
                        16.height,
                        Text(
                          AppLocalizations.of(context)!.type,
                          style: AppStyles.text14PxMedium(context).copyWith(
                            color: isDark
                                ? Colors.white70
                                : AppColors.textPrimary,
                          ),
                        ),
                        12.height,
                        Row(
                          children: [
                            ChoiceChip(
                              label: Text(
                                AppLocalizations.of(context)!.toReceive,
                              ),
                              selected: _isCredit,
                              onSelected: (selected) {
                                setState(() => _isCredit = true);
                              },
                              selectedColor: AppColors.neonGreen.withOpacity(
                                0.2,
                              ),
                              backgroundColor: isDark
                                  ? AppColors.darkSurfaceLight
                                  : Colors.white,
                              labelStyle: AppStyles.text12PxMedium(context)
                                  .copyWith(
                                    color: _isCredit
                                        ? AppColors.neonGreen
                                        : (isDark
                                              ? Colors.white
                                              : AppColors.textPrimary),
                                  ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: _isCredit
                                      ? AppColors.neonGreen
                                      : (isDark
                                            ? AppColors.darkBorder
                                            : AppColors.borderLight),
                                ),
                              ),
                              showCheckmark: false,
                            ),
                            12.width,
                            ChoiceChip(
                              label: Text(AppLocalizations.of(context)!.toPay),
                              selected: !_isCredit,
                              onSelected: (selected) {
                                setState(() => _isCredit = false);
                              },
                              selectedColor: AppColors.neonRed.withOpacity(0.2),
                              backgroundColor: isDark
                                  ? AppColors.darkSurfaceLight
                                  : Colors.white,
                              labelStyle: AppStyles.text12PxMedium(context)
                                  .copyWith(
                                    color: !_isCredit
                                        ? AppColors.neonRed
                                        : (isDark
                                              ? Colors.white
                                              : AppColors.textPrimary),
                                  ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: !_isCredit
                                      ? AppColors.neonRed
                                      : (isDark
                                            ? AppColors.darkBorder
                                            : AppColors.borderLight),
                                ),
                              ),
                              showCheckmark: false,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppLabelledTextField(
                          label: AppLocalizations.of(context)!.address,
                          child: _buildTextField(
                            controller: _addressController,
                            label: AppLocalizations.of(context)!.address,
                            maxLines: 2,
                            icon: Icons.location_on_outlined,
                          ),
                        ),
                        AppLabelledTextField(
                          label: AppLocalizations.of(context)!.taxInfo,
                          child: _buildTextField(
                            controller: _taxController,
                            label: AppLocalizations.of(context)!.taxInfo,
                            icon: Icons.receipt_long_outlined,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdditionalInfoSection(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.additionalInfo,
              style: AppStyles.text16PxSemiBold(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            16.height,
            AppLabelledTextField(
              label: AppLocalizations.of(context)!.address,
              child: _buildTextField(
                controller: _addressController,
                label: AppLocalizations.of(context)!.address,
                maxLines: 2,
                icon: Icons.location_on_outlined,
              ),
            ),
            AppLabelledTextField(
              label: AppLocalizations.of(context)!.taxInfo,
              child: _buildTextField(
                controller: _taxController,
                label: AppLocalizations.of(context)!.taxInfo,
                icon: Icons.receipt_long_outlined,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
    String? hintText,
    IconData? icon,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: AppStyles.text14PxRegular(
          context,
        ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: hintText ?? label,
          hintStyle: AppStyles.text14PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
          prefixIcon: icon != null
              ? Icon(
                  icon,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                )
              : null,
          filled: true,
          fillColor: isDark
              ? AppColors.darkSurfaceLight
              : const Color(0xFFF6F8FC),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDark ? Colors.transparent : Colors.transparent,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryBlue,
              width: 1.5,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.neonRed, width: 1),
          ),
        ),
        validator:
            validator ??
            (value) {
              if ((value ?? '').isEmpty) {
                return AppLocalizations.of(context)!.required;
              }
              return null;
            },
      ),
    );
  }

  Color _avatarColor() {
    final signed = _signedBalance();
    if (signed == 0) {
      return AppColors.primaryBlue;
    }
    return signed < 0 ? AppColors.neonRed : AppColors.neonGreen;
  }

  double _signedBalance() {
    final raw = double.tryParse(_balanceController.text.trim()) ?? 0;
    return _isCredit ? raw : -raw;
  }

  void _updateInitials() {
    final initials = _initialsForName(_nameController.text);
    if (initials != _initials) {
      setState(() {
        _initials = initials;
      });
    }
  }

  String _initialsForName(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    if (words.length == 1) return words.first.characters.first.toUpperCase();
    final first = words.first.characters.first.toUpperCase();
    final last = words.last.characters.first.toUpperCase();
    return '$first$last';
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) {
      SnackBarUtils.warning(
        context,
        AppLocalizations.of(context)!.completeFields,
      );
      return;
    }

    final balance = double.tryParse(_balanceController.text.trim()) ?? 0;
    final signedBalance = _isCredit ? balance : -balance;

    final party = PartyEntity(
      id: _existingParty?.id ?? const Uuid().v4(),
      name: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      taxInfo: _taxController.text.trim(),
      balance: signedBalance,
      openingBalance: signedBalance,
      organizationId: await StorageHelper.getCompanyId,
    );

    print(party.toString());

    if (_isEditing) {
      print('Updating party ${party.id}');
      await _addPartyCubit.updateParty(party);
    } else {
      print('Creating new party ${party.id}');
      await _addPartyCubit.addParty(party);
    }
  }

  String? _validateName(String? value) {
    if ((value ?? '').trim().isEmpty) {
      return AppLocalizations.of(context)!.invalidName;
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return null;

    final digitsOnly = trimmed.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.length == 7 || digitsOnly.length == 10) {
      return null;
    }
    return AppLocalizations.of(context)!.invalidPhone;
  }

  String? _validateBalance(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return null;
    final parsed = double.tryParse(trimmed);
    if (parsed == null) {
      return AppLocalizations.of(context)!.invalidBalance;
    }
    return null;
  }
}
