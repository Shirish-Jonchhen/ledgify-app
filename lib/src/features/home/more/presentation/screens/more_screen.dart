import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/routes/app_router.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/theme/theme_cubit.dart';
import '../../../../../core/localization/language_cubit.dart';
import '../../../../../core/localization/calendar_cubit.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../../core/helper/storage_helper.dart';
import '../../../../../core/utils/session_manager.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import '../../../../../core/utils/utilities.dart';
import '../../../../auth/presentation/cubit/logout_cubit/logout_cubit.dart';

@RoutePage()
class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  bool _isLoggingOut = false;

  Future<void> _handleLogout() async {
    if (_isLoggingOut) return;
    context.read<LogoutCubit>().logout();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) {
        state.maybeWhen(
          loading: () => setState(() => _isLoggingOut = true),
          error: (message) {
            setState(() => _isLoggingOut = false);
            Utilities.showSnackBar(
              message: message,
              context: context,
              isError: true,
            );
          },
          success: (message) async {
            await StorageHelper.clearAll();
            await SessionManager.deleteDatabaseFile();
            if (mounted) {
              setState(() => _isLoggingOut = false);
              context.router.replace(const LoginRoute());
            }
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
            AppLocalizations.of(context)!.more,
            style: AppStyles.text20PxSemiBold(
              context,
            ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          children: [
            _sectionHeader(context, AppLocalizations.of(context)!.personal),
            16.height,
            _managementTile(
              context,
              label: AppLocalizations.of(context)!.myAccount,
              icon: Icons.person_outline_rounded,
              iconBg: AppColors.primaryBlue.withValues(alpha: 0.1),
              iconColor: AppColors.primaryBlue,
              onTap: () => context.router.push(const MyAccountRoute()),
            ),
            _managementTile(
              context,
              label: AppLocalizations.of(context)!.organizationAccount,
              icon: Icons.business_rounded,
              iconBg: const Color(0xFF0EA5E9).withOpacity(0.1),
              iconColor: const Color(0xFF0EA5E9),
              onTap: () =>
                  context.router.push(const OrganizationAccountRoute()),
            ),
            24.height,
            _sectionHeader(context, AppLocalizations.of(context)!.management),
            16.height,
            _managementTile(
              context,
              label: AppLocalizations.of(context)!.banks,
              icon: Icons.account_balance_outlined,
              iconBg: const Color(0xFF2E63FF).withValues(alpha: 0.1),
              iconColor: const Color(0xFF2E63FF),
              onTap: () => context.router.push(const BankRoute()),
            ),
            _managementTile(
              context,
              label: AppLocalizations.of(context)!.cheques,
              icon: Icons.receipt_long_outlined,
              iconBg: const Color(0xFFFF5F2D).withValues(alpha: 0.1),
              iconColor: const Color(0xFFFF5F2D),
              onTap: () => context.router.push(const ChequeRoute()),
            ),
            _managementTile(
              context,
              label: AppLocalizations.of(context)!.wallets,
              icon: Icons.account_balance_wallet_outlined,
              iconBg: const Color(0xFF00D283).withValues(alpha: 0.1),
              iconColor: const Color(0xFF00D283),
              onTap: () => context.router.push(const WalletRoute()),
            ),
            // _managementTile(
            //   context,
            //   label: AppLocalizations.of(context)!.staffs,
            //   icon: Icons.badge_outlined,
            //   iconBg: const Color(0xFF8B5CF6).withValues(alpha: 0.1),
            //   iconColor: const Color(0xFF8B5CF6),
            // ),
            _managementTile(
              context,
              label: AppLocalizations.of(context)!.reports,
              icon: Icons.bar_chart_rounded,
              iconBg: const Color(0xFFF59E0B).withValues(alpha: 0.1),
              iconColor: const Color(0xFFF59E0B),
              onTap: () => context.router.push(const ReportsRoute()),
            ),
            24.height,
            _sectionHeader(context, AppLocalizations.of(context)!.appearance),
            16.height,
            _appearanceCard(context),
            32.height,
            _sectionHeader(context, AppLocalizations.of(context)!.settings),
            16.height,
            _languageCard(context),
            16.height,
            _calendarCard(context),
            32.height,
            _logoutButton(context),
            40.height,
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: AppStyles.text14PxSemiBold(context).copyWith(
        color: isDark ? const Color(0xFF8C93A3) : AppColors.textSecondary,
      ),
    );
  }

  Widget _appearanceCard(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          final isDarkModeActive = mode == ThemeMode.dark;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isDarkModeActive
                        ? const Color(0xFF4F75FF).withValues(alpha: 0.1)
                        : const Color(0xFFF1F3F7),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isDarkModeActive ? Icons.dark_mode : Icons.light_mode,
                    color: isDarkModeActive
                        ? const Color(0xFF4F75FF)
                        : const Color(0xFFF59E0B),
                    size: 22,
                  ),
                ),
                16.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isDarkModeActive
                            ? AppLocalizations.of(context)!.darkMode
                            : AppLocalizations.of(context)!.lightMode,
                        style: AppStyles.text14PxMedium(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        isDarkModeActive
                            ? AppLocalizations.of(context)!.darkExperience
                            : AppLocalizations.of(context)!.lightExperience,
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: isDarkModeActive,
                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                  activeTrackColor: const Color(0xFF2D62FE),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _languageCard(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: BlocBuilder<LanguageCubit, Locale>(
        builder: (context, locale) {
          final isEnglish = locale.languageCode == 'en';
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.language_rounded,
                    color: AppColors.primaryBlue,
                    size: 22,
                  ),
                ),
                16.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${AppLocalizations.of(context)!.language}',
                        style: AppStyles.text14PxMedium(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        isEnglish ? 'English' : 'नेपाली',
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _showLanguageSwitcher(context),
                  child: Text(
                    AppLocalizations.of(context)!.change,
                    style: AppStyles.text14PxMedium(
                      context,
                    ).copyWith(color: AppColors.primaryBlue),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _calendarCard(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: BlocBuilder<CalendarCubit, CalendarType>(
        builder: (context, calendarType) {
          final isBs = calendarType == CalendarType.bs;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.calendar_today_rounded,
                    color: AppColors.primaryBlue,
                    size: 22,
                  ),
                ),
                16.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Calendar',
                        style: AppStyles.text14PxMedium(context).copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        isBs ? 'Bikram Sambat (BS)' : 'Gregorian (AD)',
                        style: AppStyles.text12PxRegular(context).copyWith(
                          color: isDark
                              ? const Color(0xFF8C93A3)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _showCalendarSwitcher(context),
                  child: Text(
                    AppLocalizations.of(context)!.change,
                    style: AppStyles.text14PxMedium(
                      context,
                    ).copyWith(color: AppColors.primaryBlue),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showCalendarSwitcher(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentCalendar = context.read<CalendarCubit>().state;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'Select Calendar',
                style: AppStyles.text18PxSemiBold(context),
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.date_range,
                color: AppColors.primaryBlue,
              ),
              title: Text(
                'Gregorian (AD)',
                style: AppStyles.text16PxMedium(context).copyWith(
                  color: currentCalendar == CalendarType.ad
                      ? AppColors.primaryBlue
                      : (isDark ? Colors.white : AppColors.textPrimary),
                ),
              ),
              trailing: currentCalendar == CalendarType.ad
                  ? const Icon(Icons.check_circle, color: AppColors.primaryBlue)
                  : null,
              onTap: () async {
                await context.read<CalendarCubit>().changeCalendar(
                  CalendarType.ad,
                );
                if (context.mounted) {
                  context.read<DashboardCubit>().loadDashboardData();
                  Navigator.pop(context);
                }
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.calendar_month,
                color: AppColors.primaryBlue,
              ),
              title: Text(
                'Bikram Sambat (BS)',
                style: AppStyles.text16PxMedium(context).copyWith(
                  color: currentCalendar == CalendarType.bs
                      ? AppColors.primaryBlue
                      : (isDark ? Colors.white : AppColors.textPrimary),
                ),
              ),
              trailing: currentCalendar == CalendarType.bs
                  ? const Icon(Icons.check_circle, color: AppColors.primaryBlue)
                  : null,
              onTap: () async {
                await context.read<CalendarCubit>().changeCalendar(
                  CalendarType.bs,
                );
                if (context.mounted) {
                  context.read<DashboardCubit>().loadDashboardData();
                  Navigator.pop(context);
                }
              },
            ),
            20.height,
          ],
        ),
      ),
    );
  }

  void _showLanguageSwitcher(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentLocale = context.read<LanguageCubit>().state;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1A2139) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) => SafeArea(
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
                Navigator.pop(sheetCtx);
              },
            ),
            ListTile(
              leading: const Text("🇳🇵", style: TextStyle(fontSize: 24)),
              title: Text(
                'नेपाली',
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
                Navigator.pop(sheetCtx);
              },
            ),
            20.height,
          ],
        ),
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return GestureDetector(
      onTap: _handleLogout,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFFF4D4D).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFFF4D4D).withValues(alpha: 0.2),
          ),
        ),
        child: Center(
          child: Text(
            _isLoggingOut
                ? AppLocalizations.of(context)!.loggingOut
                : AppLocalizations.of(context)!.logout,
            style: AppStyles.text16PxSemiBold(
              context,
            ).copyWith(color: const Color(0xFFFF4D4D)),
          ),
        ),
      ),
    );
  }

  Widget _managementTile(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2139) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF293046) : AppColors.borderLight,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        title: Text(
          label,
          style: AppStyles.text14PxMedium(
            context,
          ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: isDark ? const Color(0xFF5E6B7A) : AppColors.textSecondary,
        ),
        onTap: onTap,
      ),
    );
  }
}
