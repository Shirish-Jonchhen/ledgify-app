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
import 'package:ledgify/src/app/presentation/widgets/app_labelled_textfield.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_creation_payload.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_detail.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_unit_assignment.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/unit_entity.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/add_product_cubit/add_product_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/add_product_cubit/add_product_state.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_state.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key, this.productDetail});

  final ProductDetail? productDetail;

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _UnitEntry {
  String? unitId;
  String unitLabel = '';
  final TextEditingController factorController;
  final TextEditingController costController;
  final TextEditingController sellingController;

  _UnitEntry({this.unitId, double factor = 1})
    : factorController = TextEditingController(text: factor.toString()),
      costController = TextEditingController(),
      sellingController = TextEditingController();

  void dispose() {
    factorController.dispose();
    costController.dispose();
    sellingController.dispose();
  }
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _sellingController = TextEditingController();
  final _costController = TextEditingController();
  final _stockController = TextEditingController();
  late final AddProductCubit _addProductCubit;
  String _selectedType = 'service';
  final List<_UnitEntry> _unitEntries = [];
  int? _primaryUnitIndex;
  bool get _isEditing => widget.productDetail != null;

  double get _currentStock =>
      double.tryParse(_stockController.text.trim()) ?? 0;

  @override
  void initState() {
    super.initState();
    _addProductCubit = getIt<AddProductCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<UnitCubit>().loadUnits();
      }
    });
    _stockController.addListener(_onUnitFieldChanged);
    _prefillProduct();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _sellingController.dispose();
    _costController.dispose();
    _stockController.removeListener(_onUnitFieldChanged);
    _stockController.dispose();
    _clearUnitEntries();
    _addProductCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocProvider<AddProductCubit>.value(
      value: _addProductCubit,
      child: BlocListener<AddProductCubit, AddProductState>(
        listener: (context, state) {
          state.maybeWhen(
            success: () {
              context.read<InventoryCubit>().loadProducts();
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
              _isEditing
                  ? AppLocalizations.of(context)!.editProduct
                  : AppLocalizations.of(context)!.addProduct,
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
                  _buildTypeSelector(),
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.productName,
                    child: _buildTextField(
                      controller: _nameController,
                      label: AppLocalizations.of(context)!.productName,
                      icon: Icons.inventory_2_outlined,
                    ),
                  ),
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.selling,
                    child: _buildTextField(
                      controller: _sellingController,
                      label: AppLocalizations.of(context)!.selling,
                      keyboardType: TextInputType.number,
                      numeric: true,
                      icon: Icons.sell_outlined,
                    ),
                  ),
                  AppLabelledTextField(
                    label: AppLocalizations.of(context)!.cost,
                    child: _buildTextField(
                      controller: _costController,
                      label: AppLocalizations.of(context)!.cost,
                      keyboardType: TextInputType.number,
                      numeric: true,
                      icon: Icons.attach_money_outlined,
                    ),
                  ),
                  if (_selectedType == 'goods')
                    AppLabelledTextField(
                      label: AppLocalizations.of(context)!.openingStock,
                      child: _buildTextField(
                        controller: _stockController,
                        label: '0.00',
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        isStockField: true,
                        numeric: true,
                        icon: Icons.warehouse_outlined,
                      ),
                    ),
                  if (_selectedType == 'goods') _buildUnitSection(),
                  24.height,
                  BlocBuilder<AddProductCubit, AddProductState>(
                    builder: (context, state) {
                      final isLoading = state is AddProductStateLoading;
                      final title = isLoading
                          ? (_isEditing
                                ? AppLocalizations.of(context)!.updating
                                : AppLocalizations.of(context)!.saving)
                          : (_isEditing
                                ? AppLocalizations.of(context)!.updateProduct
                                : AppLocalizations.of(context)!.saveProduct);
                      return AppButton(
                        title: title,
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
    TextInputType keyboardType = TextInputType.text,
    bool isStockField = false,
    bool numeric = false,
    IconData? icon,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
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
          final trimmed = value?.trim() ?? '';
          if (isStockField && trimmed.isEmpty) {
            return null;
          }
          if (!isStockField && trimmed.isEmpty) {
            return AppLocalizations.of(context)!.required;
          }
          if (numeric &&
              trimmed.isNotEmpty &&
              double.tryParse(trimmed) == null) {
            return AppLocalizations.of(
              context,
            )!.invalidBalance; // Reusing balance error for numeric
          }
          return null;
        },
      ),
    );
  }

  Widget _buildTypeSelector() {
    final options = [
      {'value': 'service', 'label': AppLocalizations.of(context)!.service},
      {'value': 'goods', 'label': AppLocalizations.of(context)!.goods},
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: _selectedType,
        items: options
            .map(
              (option) => DropdownMenuItem<String>(
                value: option['value'],
                child: Text(option['label']!),
              ),
            )
            .toList(),
        decoration: InputDecoration(
          labelText: AppLocalizations.of(context)!.productType,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onChanged: (value) {
          setState(() {
            _selectedType = value ?? 'service';
            if (_selectedType != 'goods') {
              _clearUnitEntries();
              _stockController.clear();
            }
          });
        },
      ),
    );
  }

  Widget _buildUnitSection() {
    return BlocBuilder<UnitCubit, UnitState>(
      builder: (context, state) {
        if (state is UnitStateInitial || state is UnitStateLoading) {
          return const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: SizedBox(
              height: 60,
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        if (state is UnitStateFailure) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              state.message,
              style: AppStyles.text12PxRegular(
                context,
              ).copyWith(color: AppColors.negativeColor),
            ),
          );
        }

        final List<UnitEntity> units = (state is UnitStateSuccess)
            ? state.units
            : [];
        if (units.isEmpty) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'You must add a unit before assigning goods.',
              style: AppStyles.text12PxRegular(
                context,
              ).copyWith(color: AppColors.textSecondary),
            ),
          );
        }

        final canAddMore = _unitEntries.length < units.length;

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.units,
                    style: AppStyles.text14PxSemiBold(context),
                  ),
                  TextButton.icon(
                    onPressed: canAddMore ? _addUnitEntry : null,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(
                      AppLocalizations.of(context)!.addUnit,
                      style: AppStyles.text12PxRegular(context).copyWith(
                        color: canAddMore
                            ? AppColors.primaryColor
                            : AppColors.textSecondary,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      minimumSize: const Size(0, 0),
                    ),
                  ),
                ],
              ),
              if (_unitEntries.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    'Add at least one unit assignment for goods.',
                    style: AppStyles.text12PxRegular(
                      context,
                    ).copyWith(color: AppColors.textSecondary),
                  ),
                ),
              ...List.generate(
                _unitEntries.length,
                (index) => _buildUnitEntry(index, units),
              ),
              if (_unitEntries.isNotEmpty) const SizedBox(height: 12),
              if (_unitEntries.isNotEmpty) _buildStockSummary(units),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUnitEntry(int index, List<UnitEntity> units) {
    final entry = _unitEntries[index];
    final usedUnitIds = _unitEntries
        .where((e) => e != entry)
        .map((e) => e.unitId)
        .whereType<String>()
        .toSet();
    final availableUnits = units
        .where(
          (unit) => !usedUnitIds.contains(unit.id) || unit.id == entry.unitId,
        )
        .toList();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: FormField<String>(
                  initialValue: entry.unitLabel,
                  validator: (_) {
                    if (_selectedType == 'goods' &&
                        (entry.unitId == null || entry.unitId!.isEmpty)) {
                      return AppLocalizations.of(context)!.required;
                    }
                    return null;
                  },
                  builder: (field) => GestureDetector(
                    onTap: () async {
                      final selected = await _showUnitPicker(
                        entry,
                        availableUnits,
                      );
                      if (selected != null) {
                        setState(() {
                          entry.unitId = selected;
                          entry.unitLabel = _unitLabel(
                            selected,
                            availableUnits,
                          );
                          field.didChange(entry.unitLabel);
                        });
                      }
                    },
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.units,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        errorText: field.errorText,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              entry.unitLabel.isNotEmpty
                                  ? entry.unitLabel
                                  : AppLocalizations.of(context)!.selectUnit,
                              style: AppStyles.text14PxRegular(context),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: _primaryUnitIndex == index
                    ? null
                    : () => _removeUnitEntry(index),
                icon: const Icon(Icons.close),
                color: AppColors.negativeColor,
                tooltip: _primaryUnitIndex == index
                    ? AppLocalizations.of(
                        context,
                      )!.setAnotherPrimaryUnitBeforeDeleting
                    : AppLocalizations.of(context)!.removeUnit,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: entry.factorController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.factor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    final parsed = double.tryParse(value ?? '');
                    if (parsed == null || parsed <= 0) {
                      return AppLocalizations.of(context)!.enterValidFactor;
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: entry.costController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.cost,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if ((value ?? '').isEmpty)
                      return AppLocalizations.of(context)!.required;
                    final parsed = double.tryParse(value!);
                    if (parsed == null)
                      return AppLocalizations.of(context)!.invalidAmount;
                    if (parsed < 0)
                      return AppLocalizations.of(
                        context,
                      )!.mustBeGreaterThanOrEqualToZero;
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: entry.sellingController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.selling,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if ((value ?? '').isEmpty)
                      return AppLocalizations.of(context)!.required;
                    final parsed = double.tryParse(value!);
                    if (parsed == null)
                      return AppLocalizations.of(context)!.invalidAmount;
                    if (parsed < 0)
                      return AppLocalizations.of(
                        context,
                      )!.mustBeGreaterThanOrEqualToZero;
                    return null;
                  },
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.primaryUnit,
                  style: AppStyles.text12PxRegular(context),
                ),
              ),
              Radio<int>(
                value: index,
                groupValue: _primaryUnitIndex,
                onChanged: (_) => _setPrimaryUnit(index),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStockSummary(List<UnitEntity> units) {
    final baseStock = _currentStock;
    final formatter = NumberFormat('#,##0.##');
    final unitMap = {for (final unit in units) unit.id: unit};
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primaryColor.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.stockOverview,
            style: AppStyles.text14PxSemiBold(context),
          ), // Stock overview
          const SizedBox(height: 8),
          Text(
            '${AppLocalizations.of(context)!.primaryUnit} (${_primaryUnitLabel(units)}): ${formatter.format(baseStock)}',
            style: AppStyles.text12PxRegular(context),
          ),
          const SizedBox(height: 8),
          ..._unitEntries.map((entry) {
            final factor =
                double.tryParse(entry.factorController.text.trim()) ?? 0;
            final equivalent = factor > 0 ? baseStock / factor : 0;
            final unitName =
                unitMap[entry.unitId]?.name ?? entry.unitId ?? 'Unit';
            final isPrimary = _unitEntries.indexOf(entry) == _primaryUnitIndex;
            return Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${unitName}${isPrimary ? ' (${AppLocalizations.of(context)!.primaryUnit})' : ''}',
                      style: AppStyles.text12PxRegular(context),
                    ),
                  ),
                  Text(
                    '${formatter.format(equivalent)} ${unitName}',
                    style: AppStyles.text12PxSemiBold(context),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  String _primaryUnitLabel(List<UnitEntity> units) {
    if (_primaryUnitIndex == null ||
        _primaryUnitIndex! >= _unitEntries.length) {
      return 'N/A';
    }
    final entry = _unitEntries[_primaryUnitIndex!];
    final unit = units.firstWhere(
      (u) => u.id == entry.unitId,
      orElse: () => UnitEntity(id: '', name: 'Unit'),
    );
    return unit.name;
  }

  void _addUnitEntry() {
    setState(() {
      _unitEntries.add(_UnitEntry());
      if (_primaryUnitIndex == null) {
        _primaryUnitIndex = _unitEntries.length - 1;
      }
    });
    _attachEntryListeners(_unitEntries.last);
  }

  void _removeUnitEntry(int index) {
    setState(() {
      _detachEntryListeners(_unitEntries[index]);
      _unitEntries[index].dispose();
      _unitEntries.removeAt(index);
      if (_unitEntries.isEmpty) {
        _primaryUnitIndex = null;
      } else if (_primaryUnitIndex != null) {
        if (_primaryUnitIndex == index) {
          _primaryUnitIndex = 0;
        } else if (_primaryUnitIndex! > index) {
          _primaryUnitIndex = _primaryUnitIndex! - 1;
        }
      }
    });
  }

  void _clearUnitEntries() {
    for (final entry in _unitEntries) {
      _detachEntryListeners(entry);
      entry.dispose();
    }
    _unitEntries.clear();
    _primaryUnitIndex = null;
  }

  void _attachEntryListeners(_UnitEntry entry) {
    entry.factorController.addListener(_onUnitFieldChanged);
    entry.costController.addListener(_onUnitFieldChanged);
    entry.sellingController.addListener(_onUnitFieldChanged);
  }

  void _detachEntryListeners(_UnitEntry entry) {
    entry.factorController.removeListener(_onUnitFieldChanged);
    entry.costController.removeListener(_onUnitFieldChanged);
    entry.sellingController.removeListener(_onUnitFieldChanged);
  }

  void _onUnitFieldChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _prefillProduct() {
    final detail = widget.productDetail;
    if (detail == null) return;
    _selectedType = (detail.product.type?.toLowerCase() == 'goods')
        ? 'goods'
        : 'service';
    _nameController.text = detail.product.name;
    _sellingController.text =
        detail.product.defaultSellingPrice?.toString() ?? '';
    _costController.text = detail.product.costPrice?.toString() ?? '';
    _stockController.text = detail.product.stock?.toString() ?? '';
    _clearUnitEntries();
    for (final unit in detail.units) {
      final entry = _UnitEntry();
      entry.unitId = unit.unitId;
      entry.factorController.text = unit.factor.toString();
      entry.costController.text = unit.costPrice.toString();
      entry.sellingController.text = unit.sellingPrice.toString();
      _unitEntries.add(entry);
      _attachEntryListeners(entry);
    }
    final primaryIndex = detail.units.indexWhere(
      (unit) => unit.isPrimary == true,
    );
    _primaryUnitIndex = primaryIndex >= 0
        ? primaryIndex
        : (_unitEntries.isNotEmpty ? 0 : null);
  }

  void _setPrimaryUnit(int index) {
    setState(() {
      _primaryUnitIndex = index;
    });
  }

  Future<String?> _showUnitPicker(
    _UnitEntry entry,
    List<UnitEntity> units,
  ) async {
    String query = '';
    List<UnitEntity> filtered = units;
    return showModalBottomSheet<String>(
      showDragHandle: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? AppColors.darkSurface
          : AppColors.whiteColor,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            final screenHeight = MediaQuery.of(context).size.height;
            filtered = units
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
                top: 16,
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SizedBox(
                height: screenHeight * 0.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(
                          context,
                        )!.searchParties, // Reusing search
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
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
                                AppLocalizations.of(context)!.noUnitsYet,
                              ),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filtered.length,
                              itemBuilder: (_, index) {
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
  }

  String _unitLabel(String? id, List<UnitEntity> units) {
    if (id == null || id.isEmpty) return '';
    final unit = units.firstWhere(
      (unit) => unit.id == id,
      orElse: () => UnitEntity(id: '', name: 'Unit'),
    );
    if (unit.shortName != null && unit.shortName!.isNotEmpty) {
      return '${unit.name} (${unit.shortName})';
    }
    return unit.name;
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) {
      SnackBarUtils.warning(context, 'Please complete all required fields');
      return;
    }

    final sellingPrice = double.tryParse(_sellingController.text.trim()) ?? 0;
    final costPrice = double.tryParse(_costController.text.trim()) ?? 0;

    final units = <ProductUnitAssignment>[];

    if (_selectedType == 'goods') {
      if (_unitEntries.isEmpty) {
        SnackBarUtils.warning(context, 'Add at least one unit');
        return;
      }

      if (_primaryUnitIndex == null ||
          _primaryUnitIndex! >= _unitEntries.length) {
        SnackBarUtils.error(context, 'Select a primary unit');
        return;
      }

      for (var i = 0; i < _unitEntries.length; i++) {
        final entry = _unitEntries[i];
        final unitId = entry.unitId;
        final factor = double.tryParse(entry.factorController.text.trim());
        if (unitId == null || factor == null || factor <= 0) {
          SnackBarUtils.warning(context, 'Resolve unit assignments');
          return;
        }
        final costPrice =
            double.tryParse(entry.costController.text.trim()) ?? 0;
        final sellingPrice =
            double.tryParse(entry.sellingController.text.trim()) ?? 0;
        units.add(
          ProductUnitAssignment(
            unitId: unitId,
            factor: factor,
            costPrice: costPrice,
            sellingPrice: sellingPrice,
            isPrimary: _primaryUnitIndex == i,
          ),
        );
      }
    }

    final double stock = _selectedType == 'goods'
        ? double.tryParse(_stockController.text.trim()) ?? 0
        : 0;
    if (_selectedType == 'goods' && stock < 0) {
      SnackBarUtils.error(context, 'Stock cannot be negative');
      return;
    }

    final productId = _isEditing
        ? widget.productDetail!.product.id
        : const Uuid().v4();
    final organizationId =
        widget.productDetail?.product.organizationId ??
        await StorageHelper.getCompanyId;
    final product = ProductCreationPayload(
      id: productId,
      name: _nameController.text.trim(),
      organizationId: organizationId,
      type: _selectedType == 'goods' ? 'Goods' : 'Service',
      defaultSellingPrice: sellingPrice,
      costPrice: costPrice,
      stock: stock,
      units: units,
    );

    if (_isEditing) {
      await _addProductCubit.updateProduct(product);
    } else {
      await _addProductCubit.addProduct(product);
    }
  }
}
