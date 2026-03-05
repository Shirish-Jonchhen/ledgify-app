import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';

import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_entity.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/unit_entity.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/get_product_detail_usecase.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_state.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_state.dart';
import 'package:ledgify/src/features/home/inventory/presentation/screens/add_product_screen.dart';
import 'package:ledgify/src/features/home/inventory/presentation/screens/add_unit_screen.dart';

@RoutePage()
class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<InventoryCubit>().loadProducts();
      context.read<UnitCubit>().loadUnits();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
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
          AppLocalizations.of(context)!.inventory,
          style: AppStyles.text20PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primaryBlue,
          indicatorSize: TabBarIndicatorSize.label,
          labelColor: AppColors.primaryBlue,
          labelStyle: AppStyles.text14PxSemiBold(context),
          unselectedLabelColor: isDark
              ? AppColors.darkTextSecondary
              : AppColors.textSecondary,
          unselectedLabelStyle: AppStyles.text14PxMedium(context),
          tabs: [
            Tab(text: AppLocalizations.of(context)!.products),
            Tab(text: AppLocalizations.of(context)!.units),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tabController.index == 0 ? _onAddProduct : _onAddUnit,
        tooltip: _tabController.index == 0
            ? AppLocalizations.of(context)!.addProduct
            : AppLocalizations.of(context)!.addUnit,
        backgroundColor: AppColors.primaryBlue,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Icon(
          _tabController.index == 0
              ? Icons.add_rounded
              : Icons.add_chart_rounded,
          color: Colors.white,
          size: 32,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildProductTab(), _buildUnitTab()],
      ),
    );
  }

  Widget _buildProductTab() {
    return BlocBuilder<InventoryCubit, InventoryState>(
      builder: (context, state) {
        if (state is InventoryStateFailure) {
          return _buildErrorState(state.message);
        }
        if (state is InventoryStateSuccess) {
          return _buildProductList(state.products);
        }
        return _buildSkeletonLoader();
      },
    );
  }

  Widget _buildUnitTab() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocBuilder<UnitCubit, UnitState>(
      builder: (context, state) {
        if (state is UnitStateFailure) {
          return _buildUnitError(state.message);
        }
        if (state is UnitStateSuccess) {
          if (state.units.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.category_outlined,
                    size: 64,
                    color: isDark
                        ? AppColors.darkTextSecondary.withOpacity(0.5)
                        : AppColors.textSecondary.withOpacity(0.5),
                  ),
                  16.height,
                  Text(
                    AppLocalizations.of(context)!.noUnitsYet,
                    style: AppStyles.text16PxMedium(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            physics: const BouncingScrollPhysics(),
            itemCount: state.units.length,
            separatorBuilder: (_, __) => 12.height,
            itemBuilder: (context, index) {
              final unit = state.units[index];
              return Slidable(
                key: ValueKey(unit.id),
                endActionPane: ActionPane(
                  motion: const DrawerMotion(),
                  extentRatio: 0.25,
                  children: [
                    SlidableAction(
                      onPressed: (_) => _handleDeleteUnit(unit),
                      backgroundColor: AppColors.neonRed,
                      foregroundColor: Colors.white,
                      icon: Icons.delete_outline_rounded,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  ],
                ),
                child: Container(
                  padding: 16.padAll,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkSurface
                        : AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: isDark
                        ? null
                        : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                    border: isDark
                        ? Border.all(color: AppColors.darkBorder)
                        : Border.all(color: AppColors.borderLight),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            unit.name,
                            style: AppStyles.text16PxSemiBold(context).copyWith(
                              color: isDark
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                          if (unit.shortName != null &&
                              unit.shortName!.isNotEmpty)
                            Text(
                              unit.shortName!,
                              style: AppStyles.text12PxRegular(context)
                                  .copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                            ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurfaceLight
                              : AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          unit.id.substring(0, 4),
                          style: AppStyles.text12PxMedium(context).copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
        return _buildSkeletonLoader();
      },
    );
  }

  Widget _buildProductList(List<ProductEntity> products) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: isDark
                  ? AppColors.darkTextSecondary.withOpacity(0.5)
                  : AppColors.textSecondary.withOpacity(0.5),
            ),
            16.height,
            Text(
              AppLocalizations.of(context)!.noProductsYet,
              style: AppStyles.text16PxMedium(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      physics: const BouncingScrollPhysics(),
      itemCount: products.length,
      separatorBuilder: (_, __) => 12.height,
      itemBuilder: (context, index) {
        final product = products[index];
        return Slidable(
          key: ValueKey(product.id),
          closeOnScroll: true,
          endActionPane: ActionPane(
            motion: const DrawerMotion(),
            extentRatio: 0.4,
            children: [
              SlidableAction(
                onPressed: (_) => _handleEdit(product),
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                icon: Icons.edit_rounded,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 2),
                spacing: 2,
              ),
              SlidableAction(
                onPressed: (_) => _handleDelete(product),
                backgroundColor: AppColors.neonRed,
                foregroundColor: Colors.white,
                icon: Icons.delete_outline_rounded,
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 2),
                spacing: 2,
              ),
            ],
          ),
          child: GestureDetector(
            onTap: () {
              context.router.push(ProductDetailRoute(product: product));
            },
            child: Container(
              padding: 16.padAll,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                border: isDark
                    ? Border.all(color: AppColors.darkBorder)
                    : Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.name,
                        style: AppStyles.text16PxSemiBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          product.type ?? AppLocalizations.of(context)!.general,
                          style: AppStyles.text10PxSemiBold(
                            context,
                          ).copyWith(color: AppColors.primaryBlue),
                        ),
                      ),
                    ],
                  ),
                  8.height,
                  Divider(
                    height: 1,
                    color: isDark
                        ? AppColors.darkBorder
                        : AppColors.borderLight,
                  ),
                  8.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.costPrice,
                            style: AppStyles.text10PxRegular(context).copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            'Rs. ${product.costPrice != null ? CurrencyFormatter.format(product.costPrice, withDecimals: true) : '--'}',
                            style: AppStyles.text12PxMedium(context).copyWith(
                              color: isDark
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment:
                            product.type?.toLowerCase() == 'goods'
                            ? CrossAxisAlignment.center
                            : CrossAxisAlignment.end,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.sellingPrice,
                            style: AppStyles.text10PxRegular(context).copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            'Rs. ${product.defaultSellingPrice != null ? CurrencyFormatter.format(product.defaultSellingPrice, withDecimals: true) : '--'}',
                            style: AppStyles.text12PxBold(
                              context,
                            ).copyWith(color: AppColors.neonGreen),
                          ),
                        ],
                      ),
                      if (product.type?.toLowerCase() == 'goods') ...[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.inStock,
                              style: AppStyles.text10PxRegular(context)
                                  .copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                            ),
                            Text(
                              product.stock != null
                                  ? product.stock!.toStringAsFixed(
                                      product.stock! ==
                                              product.stock!.roundToDouble()
                                          ? 0
                                          : 2,
                                    )
                                  : '0',
                              style: AppStyles.text12PxBold(context).copyWith(
                                color: (product.stock ?? 0) <= 5
                                    ? AppColors.negativeColor
                                    : AppColors.positiveColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorState(String message) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: AppColors.neonRed),
          16.height,
          Text(
            AppLocalizations.of(context)!.unableToLoadProducts,
            style: AppStyles.text16PxMedium(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          8.height,
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          24.height,
          SizedBox(
            width: 140,
            child: AppButton(
              title: AppLocalizations.of(context)!.retry,
              onPressed: () => context.read<InventoryCubit>().loadProducts(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnitError(String message) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: AppColors.neonRed),
          16.height,
          Text(
            AppLocalizations.of(context)!.unableToLoadUnits,
            style: AppStyles.text16PxMedium(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          8.height,
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          24.height,
          SizedBox(
            width: 140,
            child: AppButton(
              title: AppLocalizations.of(context)!.retry,
              onPressed: () => context.read<UnitCubit>().loadUnits(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonLoader() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Column(
        children: List.generate(
          5,
          (_) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: isDark
                    ? Border.all(color: AppColors.darkBorder)
                    : Border.all(color: AppColors.borderLight),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleEdit(ProductEntity product) async {
    final result = await getIt<GetProductDetailUseCase>().call(product.id);
    result.fold((error) => SnackBarUtils.show(context, _mapError(error)), (
      detail,
    ) async {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AddProductPage(productDetail: detail),
        ),
      );
      context.read<InventoryCubit>().loadProducts();
    });
  }

  Future<void> _handleDelete(ProductEntity product) async {
    final confirmed = await _showDeleteConfirmation(product);
    if (confirmed != true) return;

    final result = await context.read<InventoryCubit>().deleteProduct(
      product.id,
    );
    result.fold((error) => SnackBarUtils.show(context, _mapError(error)), (_) {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(context)!.deletedSuccess(product.name),
      );
    });
  }

  Future<void> _handleDeleteUnit(UnitEntity unit) async {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.of(context)!.deleteUnit,
          style: AppStyles.text18PxBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        content: Text(
          AppLocalizations.of(context)!.deleteUnitConfirm(unit.name),
          style: AppStyles.text14PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: AppColors.neonRed),
            ),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final result = await context.read<UnitCubit>().deleteUnit(unit.id);
    result.fold((error) => SnackBarUtils.show(context, _mapError(error)), (_) {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(context)!.deletedSuccess(unit.name),
      );
    });
  }

  Future<bool?> _showDeleteConfirmation(ProductEntity product) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.of(context)!.deleteProduct,
          style: AppStyles.text18PxBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        content: Text(
          AppLocalizations.of(context)!.deleteProductConfirm(product.name),
          style: AppStyles.text14PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: AppStyles.text14PxMedium(
                context,
              ).copyWith(color: AppColors.neonRed),
            ),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }

  String _mapError(AppError error) => error.when(
    serverError: (message) => message,
    noInternet: () => AppLocalizations.of(context)!.noInternet,
  );

  Future<void> _onAddProduct() async {
    final added = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const AddProductPage()));
    if (added == true) {
      context.read<InventoryCubit>().loadProducts();
    }
  }

  Future<void> _onAddUnit() async {
    final added = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const AddUnitPage()));
    if (added == true) {
      context.read<UnitCubit>().loadUnits();
    }
  }
}
