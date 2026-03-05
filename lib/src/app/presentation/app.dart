import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/fetch_db_cubit/fetch_db_cubit.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/login_cubit/login_cubit.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/send_resend_otp_cubit/send_resend_otp_cubit.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/verify_otp_cubit/verify_otp_cubit.dart';
import 'package:ledgify/src/features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart';
import 'package:ledgify/src/features/home/inventory/presentation/cubit/unit_cubit/unit_cubit.dart';
import 'package:ledgify/src/features/home/parties/presentation/cubit/party_cubit/party_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart';
import 'package:ledgify/src/features/home/transactions/presentation/cubit/expense_category_cubit/expense_category_cubit.dart';
import 'package:ledgify/src/features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart';
import 'package:ledgify/src/features/cheque/presentation/cubit/cheque_cubit.dart';
import 'package:ledgify/src/features/auth/presentation/cubit/logout_cubit/logout_cubit.dart';
import 'package:ledgify/src/features/organization/presentation/cubit/organization_cubit.dart';
import 'package:ledgify/src/features/profile_setup/presentation/cubit/get_all_organizations_cubit/get_all_organizations_cubit.dart';
import 'package:ledgify/src/features/profile_setup/presentation/cubit/profile_setup_cubit/profile_setup_cubit.dart';
import 'package:ledgify/src/features/sync/presentation/cubit/sync_cubit/sync_cubit.dart';
import 'package:ledgify/src/features/sync/presentation/service/sync_service.dart';

import '../../core/di/injection.dart';
import '../../core/routes/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_cubit.dart';
import '../../core/localization/language_cubit.dart';
import '../../core/localization/calendar_cubit.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../../../l10n/app_localizations.dart';
import 'package:toastification/toastification.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

class App extends StatefulWidget {
  App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  final router = getIt<AppRouter>();
  late final SyncService _syncService;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _syncService = getIt<SyncService>();
    _syncService.triggerSync();
    WidgetsBinding.instance.addObserver(this);
  }
  //
  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.resumed) {
  //     PasswordChangeService.checkPasswordChangeOnStartup(
  //       context,
  //       router: router,
  //     );
  //     PasswordChangeService.doesUserExist(context, router: router);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LanguageCubit()),
        BlocProvider(create: (context) => CalendarCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => getIt<SendResendOtpCubit>()),
        BlocProvider(create: (context) => getIt<VerifyOtpCubit>()),
        BlocProvider(create: (context) => getIt<LoginCubit>()),
        BlocProvider(create: (context) => getIt<FetchDbCubit>()),
        BlocProvider(create: (context) => getIt<DashboardCubit>()),
        BlocProvider(create: (context) => getIt<PartyCubit>()),
        BlocProvider(create: (context) => getIt<UnitCubit>()),
        BlocProvider(create: (context) => getIt<TransactionCubit>()),
        BlocProvider(create: (context) => getIt<ExpenseCategoryCubit>()),
        BlocProvider(create: (context) => getIt<ProfileSetupCubit>()),
        BlocProvider(create: (context) => getIt<GetAllOrganizationsCubit>()),
        BlocProvider(create: (context) => getIt<SyncCubit>()),
        BlocProvider(create: (context) => getIt<InventoryCubit>()),
        BlocProvider(create: (context) => getIt<BankCubit>()),
        BlocProvider(create: (context) => getIt<WalletCubit>()),
        BlocProvider(create: (context) => getIt<ChequeCubit>()),
        BlocProvider(create: (context) => getIt<LogoutCubit>()),
        BlocProvider(
          create: (context) => getIt<OrganizationCubit>()..loadOrganization(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocBuilder<LanguageCubit, Locale>(
          builder: (context, locale) {
            return BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, mode) {
                return BlocBuilder<CalendarCubit, CalendarType>(
                  builder: (context, calendarType) {
                    return ToastificationWrapper(
                      child: MaterialApp.router(
                        theme: AppTheme.light(),
                        darkTheme: AppTheme.dark(),
                        themeMode: mode,
                        locale: locale,
                        localizationsDelegates: const [
                          AppLocalizations.delegate,
                          GlobalMaterialLocalizations.delegate,
                          GlobalWidgetsLocalizations.delegate,
                          GlobalCupertinoLocalizations.delegate,
                        ],
                        supportedLocales: const [Locale('en'), Locale('ne')],
                        debugShowCheckedModeBanner: false,
                        routerConfig: router.config(
                          navigatorObservers: () => [routeObserver],
                        ),
                        title: 'Ledgify',
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _syncService.dispose();
    super.dispose();
  }
}
