import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';

@RoutePage()
class BottomNavbarPage extends StatefulWidget {
  const BottomNavbarPage({super.key});

  @override
  State<BottomNavbarPage> createState() => _BottomNavbarPageState();
}

class _BottomNavbarPageState extends State<BottomNavbarPage> {
  List<PageRouteInfo> pages = [
    DashboardRoute(),
    PartiesRoute(),
    TransactionsRoute(),
    InventoryRoute(),
    MoreRoute(),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final items = [
      {
        'unselected': Icons.grid_view_outlined,
        'selected': Icons.grid_view_rounded,
        'label': AppLocalizations.of(context)!.dashboard,
      },
      {
        'unselected': Icons.groups_outlined,
        'selected': Icons.groups_rounded,
        'label': AppLocalizations.of(context)!.parties,
      },
      {
        'unselected': Icons.receipt_long_outlined,
        'selected': Icons.receipt_long_rounded,
        'label': AppLocalizations.of(context)!.transactions,
      },
      {
        'unselected': Icons.inventory_2_outlined,
        'selected': Icons.inventory_2_rounded,
        'label': AppLocalizations.of(context)!.inventory,
      },
      {
        'unselected': Icons.widgets_outlined,
        'selected': Icons.widgets_rounded,
        'label': AppLocalizations.of(context)!.more,
      },
    ];

    return AutoTabsRouter(
      routes: pages,
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        final index = tabsRouter.activeIndex;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          resizeToAvoidBottomInset: false,
          body: child,
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkBackground : Colors.white,
              border: Border(
                top: BorderSide(
                  width: 1,
                  color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom + 8,
              top: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(items.length, (i) {
                final isSelected = i == index;
                final selectedColor = AppColors.primaryBlue;
                final unselectedColor = isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary;

                return GestureDetector(
                  onTap: () => tabsRouter.setActiveIndex(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: MediaQuery.of(context).size.width / 5,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSelected
                              ? (items[i]['selected'] as IconData)
                              : (items[i]['unselected'] as IconData),
                          size: 24,
                          color: isSelected ? selectedColor : unselectedColor,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          items[i]['label'] as String,
                          style: AppStyles.text10PxMedium(context).copyWith(
                            color: isSelected ? selectedColor : unselectedColor,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }
}
