import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/transaction_entity.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_payment_in_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_payment_out_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_sale_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_purchase_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_sales_return_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_purchase_return_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/add_expense_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/internal_transfer_screen.dart';
import 'package:ledgify/src/features/home/transactions/presentation/screens/transaction_detail_screen.dart';

import '../../app/presentation/bottom_navbar_screen.dart';
import '../../app/presentation/splash_screen.dart';
import '../../features/app_start/presentation/screens/on_boarding_screen.dart';
import '../../features/auth/data/model/auth_response/auth_response.dart';
import '../../features/auth/data/model/otp_response/otp_response.dart';
import '../../features/auth/presentation/screens/downloading_profile_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/home/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/home/inventory/presentation/screens/inventory_screen.dart';
import '../../features/home/inventory/presentation/screens/product_detail_screen.dart';
import '../../features/home/inventory/domain/entities/product_entity.dart';
import '../../features/bank/domain/entities/bank_entity.dart';
import '../../features/bank/presentation/screens/add_bank_screen.dart';
import '../../features/bank/presentation/screens/bank_screen.dart';
import '../../features/bank/presentation/screens/bank_detail_screen.dart';
import '../../features/wallet/domain/entities/wallet_entity.dart';
import '../../features/wallet/presentation/screens/add_wallet_screen.dart';
import '../../features/wallet/presentation/screens/wallet_screen.dart';
import '../../features/wallet/presentation/screens/wallet_detail_screen.dart';
import '../../features/wallet/presentation/screens/wallet_screen.dart';
import '../../features/home/more/presentation/screens/more_screen.dart';
import '../../features/home/parties/presentation/screens/parties_screen.dart';
import '../../features/home/transactions/presentation/screens/transactions_screen.dart';
import '../../features/profile_setup/presentation/screens/profile_setup_screen.dart';
import '../../features/profile_setup/presentation/screens/select_company_screen.dart';

import '../../features/cheque/presentation/screens/cheque_screen.dart';
import '../../features/home/reports/presentation/screens/reports_screen.dart';
import '../../features/home/reports/presentation/screens/transaction_summary_report_screen.dart';
import '../../features/home/reports/presentation/screens/profit_loss_report_screen.dart';
import '../../features/home/reports/presentation/screens/outstanding_report_screen.dart';
import '../../features/home/reports/presentation/screens/day_book_report_screen.dart';
import '../../features/home/reports/presentation/screens/expense_category_report_screen.dart';
import '../../features/home/reports/presentation/screens/party_ledger_report_screen.dart';
import '../../features/home/reports/presentation/screens/cash_bank_report_screen.dart';
import '../../features/home/reports/presentation/screens/stock_report_screen.dart';
import '../../features/home/reports/presentation/screens/sales_purchase_report_screen.dart';
import '../../features/home/reports/presentation/screens/tax_report_screen.dart';
import '../../features/home/reports/presentation/screens/cheque_report_screen.dart';
import '../../features/home/more/presentation/screens/my_account_screen.dart';
import '../../features/home/more/presentation/screens/organization_account_screen.dart';
import '../../features/home/transactions/presentation/screens/quick_pos_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  // TODO: implement routes
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashScreenRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: OtpRoute.page),
    AutoRoute(page: OnBoardingScreenRoute.page),
    AutoRoute(page: DownloadingProfileRoute.page),
    AutoRoute(page: ProfileSetupRoute.page),
    AutoRoute(page: SelectCompanyRoute.page),
    AutoRoute(
      page: BottomNavbarRoute.page,
      children: [
        AutoRoute(page: DashboardRoute.page),
        AutoRoute(page: PartiesRoute.page),
        AutoRoute(page: TransactionsRoute.page),
        AutoRoute(page: InventoryRoute.page),
        AutoRoute(page: MoreRoute.page),
      ],
    ),
    AutoRoute(page: BankRoute.page),
    AutoRoute(page: WalletRoute.page),
    AutoRoute(page: AddWalletRoute.page),
    AutoRoute(page: AddBankRoute.page),
    AutoRoute(page: ChequeRoute.page),
    AutoRoute(page: AddPaymentInRoute.page),
    AutoRoute(page: AddPaymentOutRoute.page),
    AutoRoute(page: AddSaleRoute.page),
    AutoRoute(page: AddPurchaseRoute.page),
    AutoRoute(page: AddSalesReturnRoute.page),
    AutoRoute(page: AddPurchaseReturnRoute.page),
    AutoRoute(page: AddExpenseRoute.page),
    AutoRoute(page: InternalTransferRoute.page),
    AutoRoute(page: ReportsRoute.page),
    AutoRoute(page: TransactionSummaryReportRoute.page),
    AutoRoute(page: ProfitLossReportRoute.page),
    AutoRoute(page: OutstandingReportRoute.page),
    AutoRoute(page: DayBookReportRoute.page),
    AutoRoute(page: ExpenseCategoryReportRoute.page),
    AutoRoute(page: PartyLedgerReportRoute.page),
    AutoRoute(page: CashBankBookReportRoute.page),
    AutoRoute(page: StockReportRoute.page),
    AutoRoute(page: SalesPurchaseReportRoute.page),
    AutoRoute(page: TaxReportRoute.page),
    AutoRoute(page: ChequeReportRoute.page),
    AutoRoute(page: QuickPosRoute.page),
    AutoRoute(page: MyAccountRoute.page),
    AutoRoute(page: OrganizationAccountRoute.page),
    AutoRoute(page: TransactionDetailRoute.page),
    AutoRoute(page: ProductDetailRoute.page),
    AutoRoute(page: BankDetailRoute.page),
    AutoRoute(page: WalletDetailRoute.page),
  ];
}
