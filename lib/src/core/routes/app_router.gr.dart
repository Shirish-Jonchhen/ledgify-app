// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AddBankPage]
class AddBankRoute extends PageRouteInfo<AddBankRouteArgs> {
  AddBankRoute({Key? key, BankEntity? bank, List<PageRouteInfo>? children})
    : super(
        AddBankRoute.name,
        args: AddBankRouteArgs(key: key, bank: bank),
        initialChildren: children,
      );

  static const String name = 'AddBankRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddBankRouteArgs>(
        orElse: () => const AddBankRouteArgs(),
      );
      return AddBankPage(key: args.key, bank: args.bank);
    },
  );
}

class AddBankRouteArgs {
  const AddBankRouteArgs({this.key, this.bank});

  final Key? key;

  final BankEntity? bank;

  @override
  String toString() {
    return 'AddBankRouteArgs{key: $key, bank: $bank}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddBankRouteArgs) return false;
    return key == other.key && bank == other.bank;
  }

  @override
  int get hashCode => key.hashCode ^ bank.hashCode;
}

/// generated route for
/// [AddExpensePage]
class AddExpenseRoute extends PageRouteInfo<void> {
  const AddExpenseRoute({List<PageRouteInfo>? children})
    : super(AddExpenseRoute.name, initialChildren: children);

  static const String name = 'AddExpenseRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddExpensePage();
    },
  );
}

/// generated route for
/// [AddPaymentInPage]
class AddPaymentInRoute extends PageRouteInfo<void> {
  const AddPaymentInRoute({List<PageRouteInfo>? children})
    : super(AddPaymentInRoute.name, initialChildren: children);

  static const String name = 'AddPaymentInRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddPaymentInPage();
    },
  );
}

/// generated route for
/// [AddPaymentOutPage]
class AddPaymentOutRoute extends PageRouteInfo<void> {
  const AddPaymentOutRoute({List<PageRouteInfo>? children})
    : super(AddPaymentOutRoute.name, initialChildren: children);

  static const String name = 'AddPaymentOutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddPaymentOutPage();
    },
  );
}

/// generated route for
/// [AddPurchasePage]
class AddPurchaseRoute extends PageRouteInfo<void> {
  const AddPurchaseRoute({List<PageRouteInfo>? children})
    : super(AddPurchaseRoute.name, initialChildren: children);

  static const String name = 'AddPurchaseRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddPurchasePage();
    },
  );
}

/// generated route for
/// [AddPurchaseReturnPage]
class AddPurchaseReturnRoute extends PageRouteInfo<void> {
  const AddPurchaseReturnRoute({List<PageRouteInfo>? children})
    : super(AddPurchaseReturnRoute.name, initialChildren: children);

  static const String name = 'AddPurchaseReturnRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddPurchaseReturnPage();
    },
  );
}

/// generated route for
/// [AddSalePage]
class AddSaleRoute extends PageRouteInfo<void> {
  const AddSaleRoute({List<PageRouteInfo>? children})
    : super(AddSaleRoute.name, initialChildren: children);

  static const String name = 'AddSaleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddSalePage();
    },
  );
}

/// generated route for
/// [AddSalesReturnPage]
class AddSalesReturnRoute extends PageRouteInfo<void> {
  const AddSalesReturnRoute({List<PageRouteInfo>? children})
    : super(AddSalesReturnRoute.name, initialChildren: children);

  static const String name = 'AddSalesReturnRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddSalesReturnPage();
    },
  );
}

/// generated route for
/// [AddWalletPage]
class AddWalletRoute extends PageRouteInfo<AddWalletRouteArgs> {
  AddWalletRoute({
    Key? key,
    WalletEntity? wallet,
    List<PageRouteInfo>? children,
  }) : super(
         AddWalletRoute.name,
         args: AddWalletRouteArgs(key: key, wallet: wallet),
         initialChildren: children,
       );

  static const String name = 'AddWalletRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddWalletRouteArgs>(
        orElse: () => const AddWalletRouteArgs(),
      );
      return AddWalletPage(key: args.key, wallet: args.wallet);
    },
  );
}

class AddWalletRouteArgs {
  const AddWalletRouteArgs({this.key, this.wallet});

  final Key? key;

  final WalletEntity? wallet;

  @override
  String toString() {
    return 'AddWalletRouteArgs{key: $key, wallet: $wallet}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddWalletRouteArgs) return false;
    return key == other.key && wallet == other.wallet;
  }

  @override
  int get hashCode => key.hashCode ^ wallet.hashCode;
}

/// generated route for
/// [BankDetailPage]
class BankDetailRoute extends PageRouteInfo<BankDetailRouteArgs> {
  BankDetailRoute({
    Key? key,
    required BankEntity bank,
    List<PageRouteInfo>? children,
  }) : super(
         BankDetailRoute.name,
         args: BankDetailRouteArgs(key: key, bank: bank),
         initialChildren: children,
       );

  static const String name = 'BankDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BankDetailRouteArgs>();
      return BankDetailPage(key: args.key, bank: args.bank);
    },
  );
}

class BankDetailRouteArgs {
  const BankDetailRouteArgs({this.key, required this.bank});

  final Key? key;

  final BankEntity bank;

  @override
  String toString() {
    return 'BankDetailRouteArgs{key: $key, bank: $bank}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BankDetailRouteArgs) return false;
    return key == other.key && bank == other.bank;
  }

  @override
  int get hashCode => key.hashCode ^ bank.hashCode;
}

/// generated route for
/// [BankPage]
class BankRoute extends PageRouteInfo<void> {
  const BankRoute({List<PageRouteInfo>? children})
    : super(BankRoute.name, initialChildren: children);

  static const String name = 'BankRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BankPage();
    },
  );
}

/// generated route for
/// [BottomNavbarPage]
class BottomNavbarRoute extends PageRouteInfo<void> {
  const BottomNavbarRoute({List<PageRouteInfo>? children})
    : super(BottomNavbarRoute.name, initialChildren: children);

  static const String name = 'BottomNavbarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BottomNavbarPage();
    },
  );
}

/// generated route for
/// [CashBankBookReportPage]
class CashBankBookReportRoute extends PageRouteInfo<void> {
  const CashBankBookReportRoute({List<PageRouteInfo>? children})
    : super(CashBankBookReportRoute.name, initialChildren: children);

  static const String name = 'CashBankBookReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CashBankBookReportPage();
    },
  );
}

/// generated route for
/// [ChequePage]
class ChequeRoute extends PageRouteInfo<void> {
  const ChequeRoute({List<PageRouteInfo>? children})
    : super(ChequeRoute.name, initialChildren: children);

  static const String name = 'ChequeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ChequePage();
    },
  );
}

/// generated route for
/// [ChequeReportPage]
class ChequeReportRoute extends PageRouteInfo<void> {
  const ChequeReportRoute({List<PageRouteInfo>? children})
    : super(ChequeReportRoute.name, initialChildren: children);

  static const String name = 'ChequeReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ChequeReportPage();
    },
  );
}

/// generated route for
/// [DashboardPage]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardPage();
    },
  );
}

/// generated route for
/// [DayBookReportPage]
class DayBookReportRoute extends PageRouteInfo<void> {
  const DayBookReportRoute({List<PageRouteInfo>? children})
    : super(DayBookReportRoute.name, initialChildren: children);

  static const String name = 'DayBookReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DayBookReportPage();
    },
  );
}

/// generated route for
/// [DownloadingProfilePage]
class DownloadingProfileRoute
    extends PageRouteInfo<DownloadingProfileRouteArgs> {
  DownloadingProfileRoute({
    Key? key,
    required AuthResponse authResponse,
    List<PageRouteInfo>? children,
  }) : super(
         DownloadingProfileRoute.name,
         args: DownloadingProfileRouteArgs(
           key: key,
           authResponse: authResponse,
         ),
         initialChildren: children,
       );

  static const String name = 'DownloadingProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DownloadingProfileRouteArgs>();
      return DownloadingProfilePage(
        key: args.key,
        authResponse: args.authResponse,
      );
    },
  );
}

class DownloadingProfileRouteArgs {
  const DownloadingProfileRouteArgs({this.key, required this.authResponse});

  final Key? key;

  final AuthResponse authResponse;

  @override
  String toString() {
    return 'DownloadingProfileRouteArgs{key: $key, authResponse: $authResponse}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DownloadingProfileRouteArgs) return false;
    return key == other.key && authResponse == other.authResponse;
  }

  @override
  int get hashCode => key.hashCode ^ authResponse.hashCode;
}

/// generated route for
/// [ExpenseCategoryReportPage]
class ExpenseCategoryReportRoute extends PageRouteInfo<void> {
  const ExpenseCategoryReportRoute({List<PageRouteInfo>? children})
    : super(ExpenseCategoryReportRoute.name, initialChildren: children);

  static const String name = 'ExpenseCategoryReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ExpenseCategoryReportPage();
    },
  );
}

/// generated route for
/// [InternalTransferPage]
class InternalTransferRoute extends PageRouteInfo<void> {
  const InternalTransferRoute({List<PageRouteInfo>? children})
    : super(InternalTransferRoute.name, initialChildren: children);

  static const String name = 'InternalTransferRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const InternalTransferPage();
    },
  );
}

/// generated route for
/// [InventoryPage]
class InventoryRoute extends PageRouteInfo<void> {
  const InventoryRoute({List<PageRouteInfo>? children})
    : super(InventoryRoute.name, initialChildren: children);

  static const String name = 'InventoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const InventoryPage();
    },
  );
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginPage();
    },
  );
}

/// generated route for
/// [MorePage]
class MoreRoute extends PageRouteInfo<void> {
  const MoreRoute({List<PageRouteInfo>? children})
    : super(MoreRoute.name, initialChildren: children);

  static const String name = 'MoreRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MorePage();
    },
  );
}

/// generated route for
/// [MyAccountPage]
class MyAccountRoute extends PageRouteInfo<void> {
  const MyAccountRoute({List<PageRouteInfo>? children})
    : super(MyAccountRoute.name, initialChildren: children);

  static const String name = 'MyAccountRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyAccountPage();
    },
  );
}

/// generated route for
/// [OnBoardingScreenPage]
class OnBoardingScreenRoute extends PageRouteInfo<void> {
  const OnBoardingScreenRoute({List<PageRouteInfo>? children})
    : super(OnBoardingScreenRoute.name, initialChildren: children);

  static const String name = 'OnBoardingScreenRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnBoardingScreenPage();
    },
  );
}

/// generated route for
/// [OrganizationAccountPage]
class OrganizationAccountRoute extends PageRouteInfo<void> {
  const OrganizationAccountRoute({List<PageRouteInfo>? children})
    : super(OrganizationAccountRoute.name, initialChildren: children);

  static const String name = 'OrganizationAccountRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OrganizationAccountPage();
    },
  );
}

/// generated route for
/// [OtpPage]
class OtpRoute extends PageRouteInfo<OtpRouteArgs> {
  OtpRoute({
    Key? key,
    required OtpResponse otpResponse,
    required String phoneNumber,
    List<PageRouteInfo>? children,
  }) : super(
         OtpRoute.name,
         args: OtpRouteArgs(
           key: key,
           otpResponse: otpResponse,
           phoneNumber: phoneNumber,
         ),
         initialChildren: children,
       );

  static const String name = 'OtpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpRouteArgs>();
      return OtpPage(
        key: args.key,
        otpResponse: args.otpResponse,
        phoneNumber: args.phoneNumber,
      );
    },
  );
}

class OtpRouteArgs {
  const OtpRouteArgs({
    this.key,
    required this.otpResponse,
    required this.phoneNumber,
  });

  final Key? key;

  final OtpResponse otpResponse;

  final String phoneNumber;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, otpResponse: $otpResponse, phoneNumber: $phoneNumber}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpRouteArgs) return false;
    return key == other.key &&
        otpResponse == other.otpResponse &&
        phoneNumber == other.phoneNumber;
  }

  @override
  int get hashCode =>
      key.hashCode ^ otpResponse.hashCode ^ phoneNumber.hashCode;
}

/// generated route for
/// [OutstandingReportPage]
class OutstandingReportRoute extends PageRouteInfo<void> {
  const OutstandingReportRoute({List<PageRouteInfo>? children})
    : super(OutstandingReportRoute.name, initialChildren: children);

  static const String name = 'OutstandingReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OutstandingReportPage();
    },
  );
}

/// generated route for
/// [PartiesPage]
class PartiesRoute extends PageRouteInfo<void> {
  const PartiesRoute({List<PageRouteInfo>? children})
    : super(PartiesRoute.name, initialChildren: children);

  static const String name = 'PartiesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PartiesPage();
    },
  );
}

/// generated route for
/// [PartyLedgerReportPage]
class PartyLedgerReportRoute extends PageRouteInfo<void> {
  const PartyLedgerReportRoute({List<PageRouteInfo>? children})
    : super(PartyLedgerReportRoute.name, initialChildren: children);

  static const String name = 'PartyLedgerReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PartyLedgerReportPage();
    },
  );
}

/// generated route for
/// [ProductDetailPage]
class ProductDetailRoute extends PageRouteInfo<ProductDetailRouteArgs> {
  ProductDetailRoute({
    Key? key,
    required ProductEntity product,
    List<PageRouteInfo>? children,
  }) : super(
         ProductDetailRoute.name,
         args: ProductDetailRouteArgs(key: key, product: product),
         initialChildren: children,
       );

  static const String name = 'ProductDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailRouteArgs>();
      return ProductDetailPage(key: args.key, product: args.product);
    },
  );
}

class ProductDetailRouteArgs {
  const ProductDetailRouteArgs({this.key, required this.product});

  final Key? key;

  final ProductEntity product;

  @override
  String toString() {
    return 'ProductDetailRouteArgs{key: $key, product: $product}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductDetailRouteArgs) return false;
    return key == other.key && product == other.product;
  }

  @override
  int get hashCode => key.hashCode ^ product.hashCode;
}

/// generated route for
/// [ProfileSetupPage]
class ProfileSetupRoute extends PageRouteInfo<void> {
  const ProfileSetupRoute({List<PageRouteInfo>? children})
    : super(ProfileSetupRoute.name, initialChildren: children);

  static const String name = 'ProfileSetupRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileSetupPage();
    },
  );
}

/// generated route for
/// [ProfitLossReportPage]
class ProfitLossReportRoute extends PageRouteInfo<void> {
  const ProfitLossReportRoute({List<PageRouteInfo>? children})
    : super(ProfitLossReportRoute.name, initialChildren: children);

  static const String name = 'ProfitLossReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfitLossReportPage();
    },
  );
}

/// generated route for
/// [QuickPosPage]
class QuickPosRoute extends PageRouteInfo<void> {
  const QuickPosRoute({List<PageRouteInfo>? children})
    : super(QuickPosRoute.name, initialChildren: children);

  static const String name = 'QuickPosRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const QuickPosPage();
    },
  );
}

/// generated route for
/// [ReportsPage]
class ReportsRoute extends PageRouteInfo<void> {
  const ReportsRoute({List<PageRouteInfo>? children})
    : super(ReportsRoute.name, initialChildren: children);

  static const String name = 'ReportsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ReportsPage();
    },
  );
}

/// generated route for
/// [SalesPurchaseReportPage]
class SalesPurchaseReportRoute extends PageRouteInfo<void> {
  const SalesPurchaseReportRoute({List<PageRouteInfo>? children})
    : super(SalesPurchaseReportRoute.name, initialChildren: children);

  static const String name = 'SalesPurchaseReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SalesPurchaseReportPage();
    },
  );
}

/// generated route for
/// [SelectCompanyPage]
class SelectCompanyRoute extends PageRouteInfo<void> {
  const SelectCompanyRoute({List<PageRouteInfo>? children})
    : super(SelectCompanyRoute.name, initialChildren: children);

  static const String name = 'SelectCompanyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SelectCompanyPage();
    },
  );
}

/// generated route for
/// [SplashScreenPage]
class SplashScreenRoute extends PageRouteInfo<void> {
  const SplashScreenRoute({List<PageRouteInfo>? children})
    : super(SplashScreenRoute.name, initialChildren: children);

  static const String name = 'SplashScreenRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreenPage();
    },
  );
}

/// generated route for
/// [StockReportPage]
class StockReportRoute extends PageRouteInfo<void> {
  const StockReportRoute({List<PageRouteInfo>? children})
    : super(StockReportRoute.name, initialChildren: children);

  static const String name = 'StockReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const StockReportPage();
    },
  );
}

/// generated route for
/// [TaxReportPage]
class TaxReportRoute extends PageRouteInfo<void> {
  const TaxReportRoute({List<PageRouteInfo>? children})
    : super(TaxReportRoute.name, initialChildren: children);

  static const String name = 'TaxReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TaxReportPage();
    },
  );
}

/// generated route for
/// [TransactionDetailPage]
class TransactionDetailRoute extends PageRouteInfo<TransactionDetailRouteArgs> {
  TransactionDetailRoute({
    Key? key,
    required TransactionEntity transaction,
    List<PageRouteInfo>? children,
  }) : super(
         TransactionDetailRoute.name,
         args: TransactionDetailRouteArgs(key: key, transaction: transaction),
         initialChildren: children,
       );

  static const String name = 'TransactionDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransactionDetailRouteArgs>();
      return TransactionDetailPage(
        key: args.key,
        transaction: args.transaction,
      );
    },
  );
}

class TransactionDetailRouteArgs {
  const TransactionDetailRouteArgs({this.key, required this.transaction});

  final Key? key;

  final TransactionEntity transaction;

  @override
  String toString() {
    return 'TransactionDetailRouteArgs{key: $key, transaction: $transaction}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TransactionDetailRouteArgs) return false;
    return key == other.key && transaction == other.transaction;
  }

  @override
  int get hashCode => key.hashCode ^ transaction.hashCode;
}

/// generated route for
/// [TransactionSummaryReportPage]
class TransactionSummaryReportRoute extends PageRouteInfo<void> {
  const TransactionSummaryReportRoute({List<PageRouteInfo>? children})
    : super(TransactionSummaryReportRoute.name, initialChildren: children);

  static const String name = 'TransactionSummaryReportRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TransactionSummaryReportPage();
    },
  );
}

/// generated route for
/// [TransactionsPage]
class TransactionsRoute extends PageRouteInfo<void> {
  const TransactionsRoute({List<PageRouteInfo>? children})
    : super(TransactionsRoute.name, initialChildren: children);

  static const String name = 'TransactionsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TransactionsPage();
    },
  );
}

/// generated route for
/// [WalletDetailPage]
class WalletDetailRoute extends PageRouteInfo<WalletDetailRouteArgs> {
  WalletDetailRoute({
    Key? key,
    required WalletEntity wallet,
    List<PageRouteInfo>? children,
  }) : super(
         WalletDetailRoute.name,
         args: WalletDetailRouteArgs(key: key, wallet: wallet),
         initialChildren: children,
       );

  static const String name = 'WalletDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WalletDetailRouteArgs>();
      return WalletDetailPage(key: args.key, wallet: args.wallet);
    },
  );
}

class WalletDetailRouteArgs {
  const WalletDetailRouteArgs({this.key, required this.wallet});

  final Key? key;

  final WalletEntity wallet;

  @override
  String toString() {
    return 'WalletDetailRouteArgs{key: $key, wallet: $wallet}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WalletDetailRouteArgs) return false;
    return key == other.key && wallet == other.wallet;
  }

  @override
  int get hashCode => key.hashCode ^ wallet.hashCode;
}

/// generated route for
/// [WalletPage]
class WalletRoute extends PageRouteInfo<void> {
  const WalletRoute({List<PageRouteInfo>? children})
    : super(WalletRoute.name, initialChildren: children);

  static const String name = 'WalletRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WalletPage();
    },
  );
}
