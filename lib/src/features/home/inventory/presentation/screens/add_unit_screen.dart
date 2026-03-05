import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/unit_entity.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/add_unit_cubit/add_unit_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/add_unit_cubit/add_unit_state.dart';
import 'package:uuid/uuid.dart';

class AddUnitPage extends StatefulWidget {
  const AddUnitPage({super.key});

  @override
  State<AddUnitPage> createState() => _AddUnitPageState();
}

class _AddUnitPageState extends State<AddUnitPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _shortNameController = TextEditingController();
  late final AddUnitCubit _addUnitCubit;

  @override
  void initState() {
    super.initState();
    _addUnitCubit = getIt<AddUnitCubit>();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _shortNameController.dispose();
    _addUnitCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocProvider<AddUnitCubit>.value(
      value: _addUnitCubit,
      child: BlocListener<AddUnitCubit, AddUnitState>(
        listener: (context, state) {
          state.maybeWhen(
            success: () {
              Navigator.of(context).pop(true);
            },
            failure: (message) {
              SnackBarUtils.success(context, message);
            },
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
              AppLocalizations.of(context)!.addUnit,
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
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.unitName,
                    child: _buildTextField(
                      controller: _nameController,
                      label: AppLocalizations.of(context)!.unitName,
                      icon: Icons.scale_outlined,
                    ),
                  ),
                  16.height,
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.shortName,
                    child: _buildTextField(
                      controller: _shortNameController,
                      label: AppLocalizations.of(context)!.shortName,
                      icon: Icons.short_text_rounded,
                    ),
                  ),
                  24.height,
                  BlocBuilder<AddUnitCubit, AddUnitState>(
                    builder: (context, state) {
                      final isLoading = state is AddUnitStateLoading;
                      return AppButton(
                        title: isLoading
                            ? AppLocalizations.of(context)!.saving
                            : AppLocalizations.of(context)!.saveUnit,
                        onPressed: isLoading ? null : _onSubmit,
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    IconData? icon,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 0),
      child: TextFormField(
        controller: controller,
        style: AppStyles.text14PxRegular(
          context,
        ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: label,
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
        ),
        validator: (value) {
          if ((value ?? '').isEmpty)
            return AppLocalizations.of(context)!.required;
          return null;
        },
      ),
    );
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) {
      SnackBarUtils.warning(
        context,
        AppLocalizations.of(context)!.completeFields,
      );
      return;
    }

    final unit = UnitEntity(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      shortName: _shortNameController.text.trim(),
    );

    await _addUnitCubit.addUnit(unit);
  }
}
