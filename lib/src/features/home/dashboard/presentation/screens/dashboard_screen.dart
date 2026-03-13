import 'package:ledgify/src/core/services/local_notification_service.dart';
import 'package:ledgify/src/core/utils/snackbar_utils.dart';
import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';
import 'package:ledgify/src/core/utils/utilities.dart';
import 'package:ledgify/src/app/presentation/widgets/app_button.dart';
import 'package:ledgify/src/app/presentation/widgets/app_text_field.dart';
import 'package:ledgify/src/core/databse_repositories/organization_repository.dart';
import 'package:ledgify/src/features/home/dashboard/domain/entities/dashboard_data.dart';
import 'package:ledgify/src/features/home/dashboard/domain/entities/monthly_cash_flow.dart';
import 'package:ledgify/src/features/home/dashboard/domain/entities/recent_transaction.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_state.dart';
import 'package:ledgify/src/features/organization/presentation/cubit/organization_cubit.dart';
import 'package:ledgify/src/features/organization/presentation/cubit/organization_state.dart';

import 'package:ledgify/src/features/sync/presentation/cubit/sync_cubit/sync_cubit.dart';
import 'package:ledgify/src/features/sync/presentation/cubit/sync_cubit/sync_state.dart';

import 'package:ledgify/src/features/home/transactions/presentation/screens/add_sale_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_purchase_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_payment_in_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_payment_out_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_sales_return_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_purchase_return_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_expense_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/internal_transfer_screen.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/routes/app_router.dart';
import '../../../../../core/localization/language_cubit.dart';
import '../../../../../../l10n/app_localizations.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<ShortcutAction> _shortcutActions = const [
    ShortcutAction(Icons.shopping_cart, 'addSale'),
    ShortcutAction(Icons.assignment_return, 'salesReturn'),
    ShortcutAction(Icons.shopping_bag, 'addPurchase'),
    ShortcutAction(Icons.keyboard_return_rounded, 'purchaseReturn'),
    ShortcutAction(Icons.receipt_long, 'addExpense'),
    ShortcutAction(Icons.handshake, 'addReceiveIn'),
    ShortcutAction(Icons.money_off_csred_rounded, 'addPayout'),
    ShortcutAction(Icons.flash_on, 'quickEntry'),
    ShortcutAction(Icons.point_of_sale, 'quickPos'),
    ShortcutAction(Icons.insert_chart_rounded, 'reports'),
  ];

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return AppLocalizations.of(context)!.goodMorning;
    if (hour < 17) return AppLocalizations.of(context)!.goodAfternoon;
    return AppLocalizations.of(context)!.goodEvening;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<DashboardCubit>().loadDashboardData();
        context.read<OrganizationCubit>().loadOrganization();
      }
    });
    _loadOrganization();
  }

  String _getInitials(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) return '?';
    if (words.length == 1) return words.first[0].toUpperCase();
    return (words.first[0] + words.last[0]).toUpperCase();
  }

  Future<void> _loadOrganization() async {
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return;
    // We already have OrganizationCubit loading it, but DashboardPage might need it for other things?
    // Actually, let's keep this for "Self" party check but remove the setState of _organizationName
    final rows = await DatabaseHelper.query(
      'organizations',
      where: 'id = ?',
      whereArgs: [orgId],
    );
    if (rows.isNotEmpty && mounted) {
      // Ensure "Self" party exists for the current organization
      await OrganizationRepository().ensureSelfPartyExists(orgId);
    }
  }

  Future<void> _showOrganizationSwitcher() async {
    final userId = await StorageHelper.getUserId;
    if (userId == null) return;

    final orgs = await DatabaseHelper.query(
      'organizations',
      where: 'owner_id = ?',
      whereArgs: [userId],
    );

    if (!mounted) return;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentOrgId = await StorageHelper.getCompanyId;

    await showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                AppLocalizations.of(context)!.switchOrganization,
                style: AppStyles.text18PxSemiBold(context),
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.4,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: orgs.length,
                itemBuilder: (context, index) {
                  final org = orgs[index];
                  final isSelected = org['id'] == currentOrgId;
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primaryBlue.withValues(
                        alpha: 0.1,
                      ),
                      child: Text(
                        (org['name']?.toString() ?? '?')
                            .substring(0, 1)
                            .toUpperCase(),
                        style: TextStyle(color: AppColors.primaryBlue),
                      ),
                    ),
                    title: Text(
                      org['name']?.toString() ??
                          AppLocalizations.of(context)!.notAvailable,
                      style: AppStyles.text16PxMedium(context).copyWith(
                        color: isSelected
                            ? AppColors.primaryBlue
                            : (isDark ? Colors.white : AppColors.textPrimary),
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check_circle, color: AppColors.primaryBlue)
                        : null,
                    onTap: () {
                      Navigator.pop(context);
                      if (!isSelected) {
                        _switchCompany(
                          org['id'].toString(),
                          org['name'].toString(),
                        );
                      }
                    },
                  );
                },
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.add, color: AppColors.primaryBlue, size: 20),
              ),
              title: Text(
                AppLocalizations.of(context)!.addNewOrganization,
                style: AppStyles.text16PxMedium(
                  context,
                ).copyWith(color: AppColors.primaryBlue),
              ),
              onTap: () {
                Navigator.pop(context);
                _showAddOrganizationDialog();
              },
            ),
            10.height,
          ],
        ),
      ),
    );
  }

  Future<void> _showLanguageSwitcher() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentLocale = context.read<LanguageCubit>().state;

    await showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                AppLocalizations.of(context)!.selectLanguage,
                style: AppStyles.text18PxSemiBold(context),
              ),
            ),
            ListTile(
              leading: const Text("🇺🇸", style: TextStyle(fontSize: 24)),
              title: Text(
                'English',
                style: AppStyles.text16PxMedium(context).copyWith(
                  color: currentLocale.languageCode == 'en'
                      ? AppColors.primaryBlue
                      : (isDark ? Colors.white : AppColors.textPrimary),
                ),
              ),
              trailing: currentLocale.languageCode == 'en'
                  ? Icon(Icons.check_circle, color: AppColors.primaryBlue)
                  : null,
              onTap: () {
                context.read<LanguageCubit>().changeLanguage('en');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Text("🇳🇵", style: TextStyle(fontSize: 24)),
              title: Text(
                'नेपाली (Nepali)',
                style: AppStyles.text16PxMedium(context).copyWith(
                  color: currentLocale.languageCode == 'ne'
                      ? AppColors.primaryBlue
                      : (isDark ? Colors.white : AppColors.textPrimary),
                ),
              ),
              trailing: currentLocale.languageCode == 'ne'
                  ? Icon(Icons.check_circle, color: AppColors.primaryBlue)
                  : null,
              onTap: () {
                context.read<LanguageCubit>().changeLanguage('ne');
                Navigator.pop(context);
              },
            ),
            20.height,
          ],
        ),
      ),
    );
  }

  Future<void> _showAddOrganizationDialog() async {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final nameFocusNode = FocusNode();
    final phoneFocusNode = FocusNode();
    bool isNameFocused = false;
    bool isPhoneFocused = false;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          nameFocusNode.addListener(() {
            if (mounted)
              setDialogState(() => isNameFocused = nameFocusNode.hasFocus);
          });
          phoneFocusNode.addListener(() {
            if (mounted)
              setDialogState(() => isPhoneFocused = phoneFocusNode.hasFocus);
          });
          final isDark = Theme.of(context).brightness == Brightness.dark;

          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              AppLocalizations.of(context)!.addOrganization,
              style: AppStyles.text18PxSemiBold(context),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppTextField(
                  focusNode: nameFocusNode,
                  isFocused: isNameFocused,
                  hintText: AppLocalizations.of(context)!.organizationName,
                  controller: nameController,
                  maxLines: 1,
                ),
                16.height,
                AppTextField(
                  focusNode: phoneFocusNode,
                  isFocused: isPhoneFocused,
                  hintText: AppLocalizations.of(context)!.phoneNumberOptional,
                  controller: phoneController,
                  maxLines: 1,
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  AppLocalizations.of(context)!.cancel,
                  style: AppStyles.text14PxMedium(
                    context,
                  ).copyWith(color: AppColors.textSecondary),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  final name = nameController.text.trim();
                  final phone = phoneController.text.trim();
                  if (name.isEmpty) {
                    Utilities.showSnackBar(
                      context: context,
                      message: AppLocalizations.of(context)!.nameRequired,
                      isError: true,
                    );
                    return;
                  }
                  Navigator.pop(context);
                  await _createOrganization(name, phone.isEmpty ? null : phone);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.add,
                  style: AppStyles.text14PxSemiBold(
                    context,
                  ).copyWith(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _createOrganization(String name, String? phone) async {
    try {
      final userId = await StorageHelper.getUserId;
      if (userId == null) return;

      final orgRepo = OrganizationRepository();
      final orgData = {
        'name': name,
        'owner_id': userId,
        if (phone != null) 'contact': phone,
      };

      await orgRepo.insertOrganization(orgData);

      // Auto switch to the new organization
      final newOrgId = orgData['id'].toString();
      await _switchCompany(newOrgId, name);

      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(context)!.orgCreatedSuccess(name),
        );
      }
    } catch (e) {
      debugPrint('Error creating organization: $e');
      if (mounted) {
        Utilities.showSnackBar(
          context: context,
          message: AppLocalizations.of(context)!.failedCreateOrg,
          isError: true,
        );
      }
    }
  }

  Future<void> _switchCompany(String orgId, String orgName) async {
    await StorageHelper.saveCompanyId(companyId: orgId);
    if (mounted) {
      context.router.replaceAll([const SplashScreenRoute()]);
      Utilities.showSnackBar(
        context: context,
        message: AppLocalizations.of(context)!.switchedTo(orgName),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SyncCubit, SyncState>(
      listener: (context, state) {
        if (state.status == SyncStatus.syncing) {
          LoaderHelper.show(
            context,
            message: AppLocalizations.of(context)!.syncing,
          );
        } else {
          LoaderHelper.hide();
        }

        if (state.status == SyncStatus.success) {
          String displayTime = 'now';
          if (state.timestamp != null) {
            final dt = DateTime.tryParse(state.timestamp!);
            if (dt != null) {
              displayTime = DateHelper.format(context, dt);
            }
          }
          SnackBarUtils.success(
            context,
            AppLocalizations.of(context)!.syncedAt(displayTime),
          );
        } else if (state.status == SyncStatus.failure) {
          SnackBarUtils.error(
            context,
            state.message ?? AppLocalizations.of(context)!.syncFailed,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: BlocBuilder<DashboardCubit, DashboardState>(
            builder: (context, state) {
              if (state is DashboardStateFailure) {
                return _buildErrorState(context, state.message);
              }
              if (state is DashboardStateSuccess) {
                return _buildDashboardContent(context, state.data);
              }

              return _buildSkeletonLoader(context);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardContent(BuildContext context, DashboardData data) {
    return SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<OrganizationCubit, OrganizationState>(
            builder: (context, orgState) {
              return _buildHeroHeader(context, data, orgState.name);
            },
          ),
          20.height,
          _buildShortcutsRow(context),
          24.height,
          _buildAnalyticsSection(
            context,
            data.analytics,
            data.analyticsMonthName,
            data.toReceive,
            data.toGive,
          ),
          24.height,
          _buildCashFlowSection(context, data.cashFlow),
          24.height,
          _buildRecentTransactionsSection(context, data.recentTransactions),
          30.height,
        ],
      ),
    );
  }

  Widget _buildSkeletonLoader(BuildContext context) {
    final borderRadius = BorderRadius.circular(16);

    return Padding(
      padding: 16.padAll,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSkeletonBox(height: 90, radius: borderRadius),
            16.height,
            Row(
              children: [
                Expanded(
                  child: _buildSkeletonBox(height: 80, radius: borderRadius),
                ),
                16.width,
                Expanded(
                  child: _buildSkeletonBox(height: 80, radius: borderRadius),
                ),
              ],
            ),
            16.height,
            _buildSkeletonBox(height: 140, radius: borderRadius),
            16.height,
            _buildSkeletonBox(height: 140, radius: borderRadius),
            16.height,
            _buildSkeletonBox(height: 240, radius: borderRadius),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonBox({
    required double height,
    required BorderRadius radius,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: radius,
      ),
    );
  }

  Widget _buildAnalyticsSection(
    BuildContext context,
    Map<String, double> analytics,
    String monthName,
    double toReceive,
    double toGive,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Define colors for cards
    // Sales: Blue
    final salesColor1 = isDark
        ? const Color(0xFF2E63FF)
        : const Color(0xFF4F75FF);
    final salesColor2 = isDark
        ? const Color(0xFF152C7C)
        : const Color(0xFF2E63FF);

    // Expenses: Orange/Red
    final expenseColor1 = isDark
        ? const Color(0xFFFF5F2D)
        : const Color(0xFFFF8A65);
    final expenseColor2 = isDark
        ? const Color(0xFF83270A)
        : const Color(0xFFFF5F2D);

    // Purchase: Green/Teal
    final purchaseColor1 = isDark
        ? const Color(0xFF00D283)
        : const Color(0xFF4DB6AC);
    final purchaseColor2 = isDark
        ? const Color(0xFF065c3b)
        : const Color(0xFF00D283);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ElevatedButton(
        //   onPressed: () {
        //     print("Notification sent");
        //     // LocalNotificationService().scheduleNotification(
        //     //   id: 1,
        //     //   title: 'Test Notification',
        //     //   body: 'This is a test notification.',
        //     //   scheduledDate: DateTime.now().add(const Duration(seconds: 3)),
        //     // );
        //     LocalNotificationService().showImmediateNotification(
        //       id: 1,
        //       title: 'Test Notification',
        //       body: 'This is a test notification.',
        //       payload: 'test',
        //     );
        //   },
        //   child: Text("Notificaiton Scheduled after 3 sec"),
        // ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.dashboard,
                style: AppStyles.text18PxSemiBold(context).copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E2848)
                      : AppColors.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  monthName,
                  style: AppStyles.text12PxMedium(context).copyWith(
                    color: isDark
                        ? const Color(0xFF4F75FF)
                        : AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        16.height,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              // Using cards style for analytics
              _buildModernCard(
                context,
                title: AppLocalizations.of(context)!.sales,
                amount: analytics['Sales'] ?? 0,
                color1: salesColor1,
                color2: salesColor2,
              ),
              16.width,
              _buildModernCard(
                context,
                title: AppLocalizations.of(context)!.expenses,
                amount: analytics['Expenses'] ?? 0,
                color1: expenseColor1,
                color2: expenseColor2,
              ),
              16.width,
              _buildModernCard(
                context,
                title: AppLocalizations.of(context)!.purchase,
                amount: analytics['Purchase'] ?? 0,
                color1: purchaseColor1,
                color2: purchaseColor2,
              ),
            ],
          ),
        ),
        20.height,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: _buildStatTile(
                  context,
                  AppLocalizations.of(context)!.toReceive,
                  toReceive,
                  Icons.arrow_downward_rounded,
                  const Color(0xFF00D283).withOpacity(0.15),
                  const Color(0xFF00D283),
                ),
              ),
              16.width,
              Expanded(
                child: _buildStatTile(
                  context,
                  AppLocalizations.of(context)!.toPay,
                  toGive,
                  Icons.arrow_upward_rounded,
                  const Color(0xFFFF4D4D).withOpacity(0.15),
                  const Color(0xFFFF4D4D),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatTile(
    BuildContext context,
    String label,
    double amount,
    IconData icon,
    Color bg,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: 16.padAll,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? null : Border.all(color: AppColors.borderLight),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            padding: 10.padAll,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? const Color(0xFF8C93A3)
                        : AppColors.textSecondary,
                  ),
                ),
                4.height,
                Text(
                  'Rs. ${CurrencyFormatter.format(amount, abbreviateLargeNumbers: true)}',
                  style: AppStyles.text14PxSemiBold(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernCard(
    BuildContext context, {
    required String title,
    required double amount,
    required Color color1,
    required Color color2,
  }) {
    return Container(
      width: 160.w,
      height: 100.h,
      padding: 16.padAll,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color1, color2],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color1.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppStyles.text12PxMedium(
                  context,
                ).copyWith(color: Colors.white.withOpacity(0.9)),
              ),
              // Icon(
              //   Icons.more_horiz,
              //   color: Colors.white.withOpacity(0.6),
              //   size: 16,
              // ),
            ],
          ),
          Text(
            'Rs. ${CurrencyFormatter.format(amount, abbreviateLargeNumbers: true)}',
            style: AppStyles.text18PxBold(
              context,
            ).copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroHeader(
    BuildContext context,
    DashboardData data,
    String orgName,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _showOrganizationSwitcher,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF1E2848)
                            : AppColors.primaryColor.withOpacity(0.1),
                        child: Text(
                          _getInitials(orgName),
                          style: AppStyles.text16PxSemiBold(
                            context,
                          ).copyWith(color: AppColors.primaryColor),
                        ),
                      ),
                      12.width,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getGreeting(),
                              style: AppStyles.text12PxRegular(context)
                                  .copyWith(
                                    color:
                                        Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF8C93A3)
                                        : AppColors.textSecondary,
                                  ),
                            ),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    orgName,
                                    style: AppStyles.text16PxSemiBold(context)
                                        .copyWith(
                                          color:
                                              Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppColors.textPrimary,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                4.width,
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 18,
                                  color:
                                      Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? const Color(0xFF8C93A3)
                                      : AppColors.textSecondary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.read<SyncCubit>().syncDatabase(),
                      child: Container(
                        padding: 8.padAll,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF293046)
                                : AppColors.borderLight,
                          ),
                        ),
                        child: Icon(
                          Icons.sync_rounded,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : AppColors.textPrimary,
                          size: 20,
                        ),
                      ),
                    ),
                    10.width,
                    GestureDetector(
                      onTap: _showLanguageSwitcher,
                      child: Container(
                        padding: 8.padAll,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF293046)
                                : AppColors.borderLight,
                          ),
                        ),
                        child: Icon(
                          Icons.language_rounded,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : AppColors.textPrimary,
                          size: 20,
                        ),
                      ),
                    ),
                    // 10.width,
                    // Container(
                    //   padding: 8.padAll,
                    //   decoration: BoxDecoration(
                    //     shape: BoxShape.circle,
                    //     border: Border.all(
                    //       color: Theme.of(context).brightness == Brightness.dark
                    //           ? const Color(0xFF293046)
                    //           : AppColors.borderLight,
                    //     ),
                    //   ),
                    //   child: Icon(
                    //     Icons.notifications_none_rounded,
                    //     color: Theme.of(context).brightness == Brightness.dark
                    //         ? Colors.white
                    //         : AppColors.textPrimary,
                    //     size: 20,
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
          24.height,
          Text(
            AppLocalizations.of(context)!.totalBalance,
            style: AppStyles.text14PxRegular(context).copyWith(
              color: Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xFF8C93A3)
                  : AppColors.textSecondary,
            ),
          ),
          8.height,
          Text(
            'Rs. ${CurrencyFormatter.format(data.totalBalance)}',
            style: AppStyles.text30PxBold(context).copyWith(
              fontSize: 32.sp,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : AppColors.textPrimary,
            ),
          ),
          // if (data.growthPercentage != 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color:
                  (data.growthPercentage > 0
                          ? AppColors.neonGreen
                          : AppColors.neonRed)
                      .withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              AppLocalizations.of(context)!.growthThisMonth(
                data.growthPercentage.abs().toStringAsFixed(1),
              ),
              style: AppStyles.text12PxMedium(context).copyWith(
                color: data.growthPercentage > 0
                    ? AppColors.neonGreen
                    : AppColors.neonRed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutsRow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Deposit Color: Greenish
    final depositBg = isDark
        ? const Color(0xFF1E2848)
        : const Color(0xFFE8F5E9);
    final depositFg = isDark
        ? const Color(0xFF00D283)
        : const Color(0xFF2E7D32);

    // Transfer Color: Blueish
    final transferBg = isDark
        ? const Color(0xFF1E2848)
        : const Color(0xFFE3F2FD);
    final transferFg = isDark
        ? const Color(0xFF2E63FF)
        : const Color(0xFF1565C0);

    final textColor = isDark ? Colors.white : AppColors.textPrimary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              context,
              title: AppLocalizations.of(context)!.deposit,
              icon: isDark
                  ? Icons.add_circle_rounded
                  : Icons.add_circle_outline_rounded,
              bgColor: depositBg,
              iconColor: depositFg,
              textColor: textColor,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AddPaymentInPage()),
                );
              },
            ),
          ),
          16.width,
          Expanded(
            child: _buildActionButton(
              context,
              title: AppLocalizations.of(context)!.transfer,
              icon: Icons.swap_horiz_rounded,
              bgColor: transferBg,
              iconColor: transferFg,
              textColor: textColor,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const InternalTransferPage(),
                  ),
                );
              },
            ),
          ),
          16.width,
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A2139) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: isDark ? null : Border.all(color: AppColors.borderLight),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: IconButton(
              icon: Icon(
                isDark ? Icons.grid_view_rounded : Icons.grid_view_outlined,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              onPressed: () {
                _showShortcutsBottomSheet(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showShortcutsBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF0B1221) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: 20.padAll,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocalizations.of(context)!.quickActions,
              style: AppStyles.text18PxSemiBold(
                context,
              ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            20.height,
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: _shortcutActions
                  .map(
                    (action) => GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pop(context); // Close sheet
                        _handleShortcutTap(context, action);
                      },
                      child: ShortcutButton(action: action),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _handleShortcutTap(BuildContext context, ShortcutAction action) {
    Widget? page;
    switch (action.label) {
      case 'addSale':
        page = const AddSalePage();
        break;
      case 'salesReturn':
        page = const AddSalesReturnPage();
        break;
      case 'addPurchase':
        page = const AddPurchasePage();
        break;
      case 'purchaseReturn':
        page = const AddPurchaseReturnPage();
        break;
      case 'addExpense':
        page = const AddExpensePage();
        break;
      case 'addReceiveIn':
        page = const AddPaymentInPage();
        break;
      case 'addPayout':
        page = const AddPaymentOutPage();
        break;
      case 'reports':
        context.router.push(const ReportsRoute());
        return;
      case 'quickPos':
        context.router.push(const QuickPosRoute());
        return;
      // Add other cases as needed
    }

    if (page != null) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => page!));
    } else {
      SnackBarUtils.error(
        context,
        AppLocalizations.of(context)!.actionNotImplemented(action.label),
      );
    }
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: Theme.of(context).brightness == Brightness.light
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 22),
            8.width,
            Text(
              title,
              style: AppStyles.text14PxSemiBold(
                context,
              ).copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCashFlowSection(
    BuildContext context,
    List<MonthlyCashFlow> cashFlow,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: 20.padAll,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: isDark ? null : Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.analytics,
                    style: AppStyles.text12PxRegular(
                      context,
                    ).copyWith(color: const Color(0xFF8C93A3)),
                  ),
                  Text(
                    AppLocalizations.of(context)!.cashFlow,
                    style: AppStyles.text18PxSemiBold(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D62FE).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppLocalizations.of(context)!.monthly,
                  style: AppStyles.text12PxMedium(
                    context,
                  ).copyWith(color: const Color(0xFF2D62FE)),
                ),
              ),
            ],
          ),
          24.height,
          SizedBox(height: 220.h, child: _buildChartCard(cashFlow)),
        ],
      ),
    );
  }

  Widget _buildChartCard(List<MonthlyCashFlow> cashFlow) {
    if (cashFlow.isEmpty) {
      return const SizedBox();
    }

    final creditValues = cashFlow.map((entry) => entry.credit).toList();
    final debitValues = cashFlow.map((entry) => entry.debit).toList();
    final combinedValues = [...creditValues, ...debitValues];
    double minY = combinedValues.isEmpty ? 0 : combinedValues.reduce(min);
    double maxY = combinedValues.isEmpty ? 0 : combinedValues.reduce(max);

    if (minY == maxY) {
      maxY += 1;
      minY -= 1;
    }

    final interval = (maxY - minY) / 4;
    final axisInterval = interval <= 0 ? 1 : interval;

    return SfCartesianChart(
      tooltipBehavior: TooltipBehavior(enable: false),
      plotAreaBorderWidth: 0,
      margin: EdgeInsets.zero,
      primaryXAxis: CategoryAxis(
        labelStyle: TextStyle(color: const Color(0xFF5E6B7A), fontSize: 10.sp),
        majorTickLines: const MajorTickLines(size: 0),
        majorGridLines: const MajorGridLines(width: 0),
        axisLine: const AxisLine(width: 0),
      ),
      primaryYAxis: NumericAxis(
        isVisible: false,
        minimum: minY,
        maximum: maxY,
        interval: axisInterval.toDouble(),
      ),
      series: [
        ColumnSeries<MonthlyCashFlow, String>(
          dataSource: cashFlow,
          xValueMapper: (data, _) => data.month,
          yValueMapper: (data, _) => data.credit,
          color: AppColors.positiveColor,
          width: 0.6,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
        ColumnSeries<MonthlyCashFlow, String>(
          dataSource: cashFlow,
          xValueMapper: (data, _) => data.month,
          yValueMapper: (data, _) => data.debit,
          color: AppColors.negativeColor, // Darker bar for debit
          width: 0.6,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }

  Widget _buildRecentTransactionsSection(
    BuildContext context,
    List<RecentTransaction> transactions,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.recentTransactions,
                style: AppStyles.text18PxSemiBold(context).copyWith(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppColors.textPrimary,
                ),
              ),
              InkWell(
                onTap: () {
                  AutoTabsRouter.of(context).setActiveIndex(2);
                },
                child: Text(
                  AppLocalizations.of(context)!.viewAll,
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? const Color(0xFF8C93A3)
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          16.height,
          transactions.isEmpty
              ? SizedBox(
                  height: 120,
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.noRecentTransactions,
                      style: AppStyles.text14PxRegular(context).copyWith(
                        color: isDark
                            ? const Color(0xFF5E6B7A)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                )
              : Column(
                  children: transactions
                      .map(
                        (tx) => Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: TransactionTile(transaction: tx),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Padding(
      padding: 16.padAll,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppLocalizations.of(context)!.unableToLoadDashboard,
              style: AppStyles.text16PxMedium(
                context,
              ).copyWith(color: AppColors.negativeColor),
            ),
            8.height,
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppStyles.text14PxRegular(
                context,
              ).copyWith(color: Theme.of(context).textTheme.bodySmall?.color),
            ),
            12.height,
            AppButton(
              title: AppLocalizations.of(context)!.retry,
              onPressed: () =>
                  context.read<DashboardCubit>().loadDashboardData(),
            ),
          ],
        ),
      ),
    );
  }
}

class ShortcutAction {
  final IconData icon;
  final String label;

  const ShortcutAction(this.icon, this.label);
}

class ShortcutButton extends StatelessWidget {
  final ShortcutAction action;

  const ShortcutButton({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: 70.w,
      child: Column(
        children: [
          Container(
            padding: 12.padAll,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E2848) : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
              ),
            ),
            child: Icon(
              action.icon,
              color: const Color(0xFF4F75FF),
              size: 24.sp,
            ),
          ),
          8.height,
          Text(
            _getLocalizedLabel(context, action.label),
            textAlign: TextAlign.center,
            style: AppStyles.text10PxRegular(context).copyWith(
              color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  String _getLocalizedLabel(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'addSale':
        return l10n.addSale;
      case 'salesReturn':
        return l10n.salesReturn;
      case 'addPurchase':
        return l10n.addPurchase;
      case 'purchaseReturn':
        return l10n.purchaseReturn;
      case 'addExpense':
        return l10n.addExpense;
      case 'addReceiveIn':
        return l10n.addReceiveIn;
      case 'addPayout':
        return l10n.addPayout;
      case 'quickEntry':
        return l10n.quickEntry;
      case 'quickPos':
        return l10n.quickPos;
      case 'reports':
        return l10n.reports;
      default:
        return key;
    }
  }
}

class TransactionTile extends StatelessWidget {
  final RecentTransaction transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final time = transaction.occurredAt != null
        ? DateHelper.format(context, transaction.occurredAt!)
        : '--';

    // Determine icon and color based on type
    final isCredit = transaction.isCredit;
    final normalizedType = transaction.type.toLowerCase();
    final isSale = normalizedType == 'sale';
    final isPurchase = normalizedType == 'purchase';
    final remaining = (transaction.totalAmount - transaction.amount).clamp(
      0,
      double.infinity,
    );

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? null : Border.all(color: AppColors.borderLight),
      ),
      padding: 12.padAll,
      child: Row(
        children: [
          Container(
            padding: 10.padAll,
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF0B1221)
                  : AppColors.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _getIconForType(transaction.type),
              color: isCredit
                  ? const Color(0xFF00D283)
                  : const Color(0xFFFF4D4D),
              size: 20,
            ),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getLocalizedType(context, transaction.type),
                  style: AppStyles.text14PxSemiBold(context).copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                4.height,
                Text(
                  time,
                  style: AppStyles.text12PxRegular(context).copyWith(
                    color: isDark
                        ? const Color(0xFF8C93A3)
                        : AppColors.textSecondary,
                  ),
                ),
                if (isSale || isPurchase)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${isPurchase ? AppLocalizations.of(context)!.remainingToPay : AppLocalizations.of(context)!.remainingToReceive}: Rs. ${CurrencyFormatter.format(remaining, abbreviateLargeNumbers: true)}',
                      style: AppStyles.text10PxRegular(context).copyWith(
                        color: isDark
                            ? const Color(0xFF8C93A3)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isCredit ? "+" : "-"} Rs. ${CurrencyFormatter.format(isCredit ? (transaction.amount - transaction.serviceCharge) : transaction.amount, abbreviateLargeNumbers: true)}',
                style: AppStyles.text14PxSemiBold(context).copyWith(
                  color: isCredit
                      ? const Color(0xFF00D283)
                      : const Color(0xFFFF4D4D),
                ),
              ),
              4.height,
              Text(
                '${AppLocalizations.of(context)!.totalBill}: Rs. ${CurrencyFormatter.format(transaction.totalAmount, abbreviateLargeNumbers: true)}',
                style: AppStyles.text10PxRegular(context).copyWith(
                  color: isDark
                      ? const Color(0xFF5E6B7A)
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type.toLowerCase()) {
      case 'sale':
      case 'sales':
        return Icons.shopping_cart_outlined;
      case 'purchase':
        return Icons.shopping_bag_outlined;
      case 'expenses':
      case 'expense':
        return Icons.account_balance_wallet_outlined;
      case 'receive in':
        return Icons.arrow_downward_rounded;
      case 'payout':
        return Icons.arrow_upward_rounded;
      default:
        return Icons.attach_money;
    }
  }

  String _getLocalizedType(BuildContext context, String type) {
    final l10n = AppLocalizations.of(context)!;
    switch (type.toLowerCase()) {
      case 'sale':
        return l10n.sales;
      case 'purchase':
        return l10n.purchase;
      case 'expense':
      case 'expenses':
        return l10n.expenses;
      case 'receive in':
        return l10n.addReceiveIn; // Or a simpler "Receive In" if added
      case 'payout':
        return l10n.addPayout; // Or a simpler "Payout" if added
      default:
        return type;
    }
  }
}
