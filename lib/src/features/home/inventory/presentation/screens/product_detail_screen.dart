import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_detail.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/product_entity.dart';
import 'package:ledgify/src/features/home/inventory/domain/entities/unit_entity.dart';
import 'package:ledgify/src/features/home/inventory/domain/usecases/get_product_detail_usecase.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_state.dart';
import 'package:ledgify/src/features/home/inventory/presentation/screens/add_product_screen.dart';

@RoutePage()
class ProductDetailPage extends StatefulWidget {
  final ProductEntity product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  ProductDetail? _detail;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final useCase = getIt<GetProductDetailUseCase>();
    final result = await useCase(widget.product.id);
    if (!mounted) return;
    result.fold(
      (error) => setState(() {
        _loading = false;
        _error = error.when(
          serverError: (m) => m,
          noInternet: () => AppLocalizations.of(context)!.noInternet,
        );
      }),
      (detail) => setState(() {
        _loading = false;
        _detail = detail;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final product = _detail?.product ?? widget.product;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.productDetail,
          style: AppStyles.text18PxSemiBold(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        leading: IconButton(
          onPressed: () => context.router.pop(),
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : AppColors.textPrimary,
            size: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _handleEdit(context, product),
            icon: Icon(
              Icons.edit_rounded,
              color: AppColors.primaryBlue,
              size: 22,
            ),
          ),
          IconButton(
            onPressed: () => _showDeleteConfirmation(context, product),
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.negativeColor,
            ),
          ),
          8.width,
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? _buildErrorState(context)
          : _buildBody(context, product),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: 32.padAll,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: AppColors.negativeColor.withValues(alpha: 0.5),
            ),
            16.height,
            Text(
              _error ?? AppLocalizations.of(context)!.somethingWentWrong,
              textAlign: TextAlign.center,
              style: AppStyles.text14PxRegular(context).copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
            24.height,
            TextButton.icon(
              onPressed: _loadDetail,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(AppLocalizations.of(context)!.retry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ProductEntity product) {
    final units = _detail?.units ?? [];
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        children: [
          _buildHeaderCard(context, product),
          24.height,
          _buildPricingCard(context, product),
          if (product.type?.toLowerCase() == 'goods') ...[
            24.height,
            _buildStockCard(context, product),
          ],
          if (units.isNotEmpty) ...[
            24.height,
            _buildUnitPricingCard(context, units),
          ],
          24.height,
          _buildTimestampCard(context, product),
          32.height,
          _buildProductIdFooter(context, product),
          40.height,
        ],
      ),
    );
  }

  // ─── Header Card ───────────────────────────────────────────────────

  Widget _buildHeaderCard(BuildContext context, ProductEntity product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isService = product.type?.toLowerCase() == 'service';

    return Container(
      width: double.infinity,
      padding: 24.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Icon
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color:
                  (isService ? AppColors.primaryBlue : AppColors.positiveColor)
                      .withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isService
                  ? Icons.miscellaneous_services_rounded
                  : Icons.inventory_2_rounded,
              size: 36,
              color: isService
                  ? AppColors.primaryBlue
                  : AppColors.positiveColor,
            ),
          ),
          16.height,
          // Product name
          Text(
            product.name,
            style: AppStyles.text24PxBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            textAlign: TextAlign.center,
          ),
          12.height,
          // Type badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color:
                  (isService ? AppColors.primaryBlue : AppColors.positiveColor)
                      .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              _getLocalizedType(
                context,
                product.type ?? 'General',
              ).toUpperCase(),
              style: AppStyles.text12PxSemiBold(context).copyWith(
                color: isService
                    ? AppColors.primaryBlue
                    : AppColors.positiveColor,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Pricing Card ─────────────────────────────────────────────────

  Widget _buildPricingCard(BuildContext context, ProductEntity product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final costPrice = product.costPrice ?? 0;
    final sellingPrice = product.defaultSellingPrice ?? 0;
    final margin = sellingPrice - costPrice;
    final marginPercent = costPrice > 0 ? (margin / costPrice) * 100 : 0.0;
    final isProfit = margin >= 0;

    return Container(
      padding: 20.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.attach_money_rounded,
                size: 18,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              8.width,
              Text(
                AppLocalizations.of(context)!.pricing,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          16.height,
          // Cost + Selling row
          Row(
            children: [
              Expanded(
                child: _buildPriceBox(
                  context,
                  label: AppLocalizations.of(context)!.costPrice,
                  value:
                      'Rs. ${CurrencyFormatter.format(costPrice, withDecimals: true)}',
                  icon: Icons.shopping_cart_rounded,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
              16.width,
              Expanded(
                child: _buildPriceBox(
                  context,
                  label: AppLocalizations.of(context)!.sellingPrice,
                  value:
                      'Rs. ${CurrencyFormatter.format(sellingPrice, withDecimals: true)}',
                  icon: Icons.sell_rounded,
                  color: AppColors.positiveColor,
                ),
              ),
            ],
          ),
          16.height,
          // Margin row
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color:
                  (isProfit ? AppColors.positiveColor : AppColors.negativeColor)
                      .withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      isProfit
                          ? Icons.trending_up_rounded
                          : Icons.trending_down_rounded,
                      size: 20,
                      color: isProfit
                          ? AppColors.positiveColor
                          : AppColors.negativeColor,
                    ),
                    8.width,
                    Text(
                      isProfit
                          ? AppLocalizations.of(context)!.profitMargin
                          : AppLocalizations.of(context)!.lossMargin,
                      style: AppStyles.text14PxMedium(context).copyWith(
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
                      'Rs. ${CurrencyFormatter.format(margin.abs(), withDecimals: true)}',
                      style: AppStyles.text14PxBold(context).copyWith(
                        color: isProfit
                            ? AppColors.positiveColor
                            : AppColors.negativeColor,
                      ),
                    ),
                    Text(
                      '${marginPercent.toStringAsFixed(1)}%',
                      style: AppStyles.text10PxMedium(context).copyWith(
                        color: isProfit
                            ? AppColors.positiveColor
                            : AppColors.negativeColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceBox(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceLight : AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: color),
              6.width,
              Text(
                label,
                style: AppStyles.text10PxRegular(context).copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          8.height,
          Text(
            value,
            style: AppStyles.text16PxBold(context).copyWith(color: color),
          ),
        ],
      ),
    );
  }

  // ─── Stock Card ────────────────────────────────────────────────────

  Widget _buildStockCard(BuildContext context, ProductEntity product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final stock = product.stock ?? 0;
    final isLow = stock <= 5;
    final stockColor = isLow
        ? AppColors.negativeColor
        : AppColors.positiveColor;

    return Container(
      padding: 20.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.inventory_rounded,
                size: 18,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              8.width,
              Text(
                AppLocalizations.of(context)!.stockInformation,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          16.height,
          Row(
            children: [
              // Current Stock
              Expanded(
                child: Container(
                  padding: 16.padAll,
                  decoration: BoxDecoration(
                    color: stockColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        isLow
                            ? Icons.warning_amber_rounded
                            : Icons.check_circle_outline_rounded,
                        size: 28,
                        color: stockColor,
                      ),
                      8.height,
                      Text(
                        stock.toStringAsFixed(
                          stock == stock.roundToDouble() ? 0 : 2,
                        ),
                        style: AppStyles.text24PxBold(
                          context,
                        ).copyWith(color: stockColor),
                      ),
                      4.height,
                      Text(
                        AppLocalizations.of(context)!.inStock,
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              16.width,
              // Stock Value
              Expanded(
                child: Container(
                  padding: 16.padAll,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkSurfaceLight
                        : AppColors.backgroundColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.account_balance_wallet_rounded,
                        size: 28,
                        color: AppColors.primaryBlue,
                      ),
                      8.height,
                      Text(
                        'Rs. ${CurrencyFormatter.format(stock * (product.costPrice ?? 0))}',
                        style: AppStyles.text16PxBold(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      4.height,
                      Text(
                        AppLocalizations.of(context)!.stockValue,
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (isLow && stock > 0) ...[
            12.height,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.negativeColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 16,
                    color: AppColors.negativeColor,
                  ),
                  8.width,
                  Text(
                    AppLocalizations.of(context)!.lowStockAlert,
                    style: AppStyles.text12PxMedium(
                      context,
                    ).copyWith(color: AppColors.negativeColor),
                  ),
                ],
              ),
            ),
          ],
          if (stock <= 0) ...[
            12.height,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.negativeColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.block_rounded,
                    size: 16,
                    color: AppColors.negativeColor,
                  ),
                  8.width,
                  Text(
                    AppLocalizations.of(context)!.outOfStock,
                    style: AppStyles.text12PxMedium(
                      context,
                    ).copyWith(color: AppColors.negativeColor),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ─── Unit Pricing Card ─────────────────────────────────────────────

  Widget _buildUnitPricingCard(
    BuildContext context,
    List<ProductUnitDetail> units,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Get unit names from UnitCubit
    final unitState = context.read<UnitCubit>().state;
    final unitMap = <String, UnitEntity>{};
    if (unitState is UnitStateSuccess) {
      for (final u in unitState.units) {
        unitMap[u.id] = u;
      }
    }

    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.straighten_rounded,
                size: 18,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              8.width,
              Text(
                AppLocalizations.of(context)!.unitWisePricing,
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  AppLocalizations.of(context)!.numUnits(units.length),
                  style: AppStyles.text10PxSemiBold(
                    context,
                  ).copyWith(color: AppColors.primaryBlue),
                ),
              ),
            ],
          ),
          16.height,
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurfaceLight
                  : AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    AppLocalizations.of(context)!.units,
                    style: AppStyles.text10PxSemiBold(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.factor,
                    textAlign: TextAlign.center,
                    style: AppStyles.text10PxSemiBold(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    AppLocalizations.of(context)!.cost,
                    textAlign: TextAlign.end,
                    style: AppStyles.text10PxSemiBold(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    AppLocalizations.of(context)!.selling,
                    textAlign: TextAlign.end,
                    style: AppStyles.text10PxSemiBold(context).copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          8.height,
          // Unit rows
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: units.length,
            separatorBuilder: (_, _a) => Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Divider(
                height: 1,
                color: isDark ? AppColors.darkBorder : AppColors.borderLight,
              ),
            ),
            itemBuilder: (context, index) {
              final unit = units[index];
              final unitEntity = unitMap[unit.unitId];
              final unitName = unitEntity?.name ?? unit.unitId;

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              unitName,
                              style: AppStyles.text14PxMedium(context).copyWith(
                                color: isDark
                                    ? Colors.white
                                    : AppColors.textPrimary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (unit.isPrimary) ...[
                            4.width,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue.withValues(
                                  alpha: 0.15,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                AppLocalizations.of(context)!.primary,
                                style: AppStyles.text10PxBold(context).copyWith(
                                  color: AppColors.primaryBlue,
                                  fontSize: 7.sp,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        '×${unit.factor.toStringAsFixed(unit.factor == unit.factor.roundToDouble() ? 0 : 2)}',
                        textAlign: TextAlign.center,
                        style: AppStyles.text12PxMedium(context).copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Rs. ${CurrencyFormatter.format(unit.costPrice, withDecimals: true)}',
                        textAlign: TextAlign.end,
                        style: AppStyles.text12PxMedium(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Rs. ${CurrencyFormatter.format(unit.sellingPrice, withDecimals: true)}',
                        textAlign: TextAlign.end,
                        style: AppStyles.text12PxBold(
                          context,
                        ).copyWith(color: AppColors.positiveColor),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── Timestamps Card ───────────────────────────────────────────────

  Widget _buildTimestampCard(BuildContext context, ProductEntity product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurface.withValues(alpha: 0.5)
            : AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.borderLight,
        ),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            context,
            icon: Icons.calendar_today_rounded,
            label: AppLocalizations.of(context)!.createdAt,
            value: product.createdAt != null
                ? DateHelper.format(context, product.createdAt!)
                : 'N/A',
          ),
          12.height,
          Divider(
            height: 1,
            color: isDark ? AppColors.darkBorder : AppColors.borderLight,
          ),
          12.height,
          _buildInfoRow(
            context,
            icon: Icons.update_rounded,
            label: AppLocalizations.of(context)!.updatedAt,
            value: product.updatedAt != null
                ? DateHelper.format(context, product.updatedAt!)
                : 'N/A',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
        10.width,
        Text(
          label,
          style: AppStyles.text12PxRegular(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: AppStyles.text12PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
      ],
    );
  }

  // ─── Product ID Footer ─────────────────────────────────────────────

  Widget _buildProductIdFooter(BuildContext context, ProductEntity product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SelectableText(
      '${AppLocalizations.of(context)!.appName.toUpperCase()} ID: ${product.id}',
      style: AppStyles.text10PxRegular(context).copyWith(
        color: isDark
            ? AppColors.darkTextSecondary.withValues(alpha: 0.5)
            : AppColors.textSecondary.withValues(alpha: 0.5),
        fontFamily: 'Courier',
      ),
      textAlign: TextAlign.center,
    );
  }

  // ─── Edit ──────────────────────────────────────────────────────────

  void _handleEdit(BuildContext context, ProductEntity product) async {
    final detail = _detail;
    if (detail == null) return;

    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AddProductPage(productDetail: detail)),
    );

    if (mounted) {
      context.read<InventoryCubit>().loadProducts();
      _loadDetail(); // reload product detail
    }
  }

  // ─── Delete ────────────────────────────────────────────────────────

  void _showDeleteConfirmation(BuildContext context, ProductEntity product) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkSurface
            : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.of(context)!.deleteProduct,
          style: AppStyles.text18PxSemiBold(context),
        ),
        content: Text(
          AppLocalizations.of(context)!.deleteProductConfirm(product.name),
          style: AppStyles.text14PxRegular(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogCtx);
              final cubit = context.read<InventoryCubit>();
              final result = await cubit.deleteProduct(product.id);
              if (result.isRight() && context.mounted) {
                SnackBarUtils.success(
                  context,
                  AppLocalizations.of(context)!.deletedSuccess(
                    _getLocalizedType(context, product.type ?? 'product'),
                  ),
                );
                context.router.pop();
              } else if (result.isLeft() && context.mounted) {
                String error = AppLocalizations.of(context)!.failedToDelete;
                result.leftMap(
                  (l) => error = l.when(
                    serverError: (m) => m,
                    noInternet: () => AppLocalizations.of(context)!.noInternet,
                  ),
                );
                SnackBarUtils.error(context, error);
              }
            },
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: const TextStyle(
                color: AppColors.negativeColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getLocalizedType(BuildContext context, String type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type.toLowerCase()) {
      case 'goods':
        return l10n.goods;
      case 'service':
        return l10n.service;
      default:
        return type;
    }
  }
}
