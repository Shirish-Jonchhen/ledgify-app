// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:logger/logger.dart' as _i974;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

import '../../features/auth/data/repository/auth_repository_impl.dart' as _i409;
import '../../features/auth/data/source/auth_remote_source.dart' as _i315;
import '../../features/auth/domain/entities/usecase/fetch_db_usecase.dart'
    as _i541;
import '../../features/auth/domain/entities/usecase/login_usecase.dart'
    as _i281;
import '../../features/auth/domain/entities/usecase/logout_usecase.dart'
    as _i812;
import '../../features/auth/domain/entities/usecase/send_resend_otp_usecase.dart'
    as _i477;
import '../../features/auth/domain/entities/usecase/verify_otp_usecase.dart'
    as _i706;
import '../../features/auth/domain/repository/auth_repository.dart' as _i961;
import '../../features/auth/presentation/cubit/fetch_db_cubit/fetch_db_cubit.dart'
    as _i428;
import '../../features/auth/presentation/cubit/login_cubit/login_cubit.dart'
    as _i153;
import '../../features/auth/presentation/cubit/logout_cubit/logout_cubit.dart'
    as _i187;
import '../../features/auth/presentation/cubit/send_resend_otp_cubit/send_resend_otp_cubit.dart'
    as _i619;
import '../../features/auth/presentation/cubit/verify_otp_cubit/verify_otp_cubit.dart'
    as _i582;
import '../../features/bank/domain/repositories/bank_repository.dart' as _i538;
import '../../features/bank/domain/usecases/add_bank_usecase.dart' as _i520;
import '../../features/bank/domain/usecases/delete_bank_usecase.dart' as _i192;
import '../../features/bank/domain/usecases/get_banks_usecase.dart' as _i670;
import '../../features/bank/domain/usecases/update_bank_usecase.dart' as _i300;
import '../../features/bank/presentation/cubit/add_bank_cubit/add_bank_cubit.dart'
    as _i863;
import '../../features/bank/presentation/cubit/bank_cubit/bank_cubit.dart'
    as _i339;
import '../../features/cheque/data/repositories/cheque_repository_impl.dart'
    as _i826;
import '../../features/cheque/domain/repositories/cheque_repository.dart'
    as _i275;
import '../../features/cheque/domain/usecases/get_cheques_usecase.dart'
    as _i275;
import '../../features/cheque/domain/usecases/process_cheque_usecase.dart'
    as _i271;
import '../../features/cheque/presentation/cubit/cheque_cubit.dart' as _i138;
import '../../features/home/dashboard/data/repository/dashboard_repository_impl.dart'
    as _i373;
import '../../features/home/dashboard/domain/repositories/dashboard_repository.dart'
    as _i732;
import '../../features/home/dashboard/domain/usecases/get_dashboard_data_usecase.dart'
    as _i590;
import '../../features/home/dashboard/presentation/cubit/dashboard_cubit/dashboard_cubit.dart'
    as _i42;
import '../../features/home/inventory/data/repository/inventory_repository_impl.dart'
    as _i109;
import '../../features/home/inventory/data/repository/unit_repository_impl.dart'
    as _i749;
import '../../features/home/inventory/domain/repositories/inventory_repository.dart'
    as _i1029;
import '../../features/home/inventory/domain/repositories/unit_repository.dart'
    as _i648;
import '../../features/home/inventory/domain/usecases/add_product_usecase.dart'
    as _i228;
import '../../features/home/inventory/domain/usecases/add_unit_usecase.dart'
    as _i746;
import '../../features/home/inventory/domain/usecases/delete_product_usecase.dart'
    as _i579;
import '../../features/home/inventory/domain/usecases/delete_unit_usecase.dart'
    as _i37;
import '../../features/home/inventory/domain/usecases/get_product_detail_usecase.dart'
    as _i409;
import '../../features/home/inventory/domain/usecases/get_products_usecase.dart'
    as _i578;
import '../../features/home/inventory/domain/usecases/get_units_usecase.dart'
    as _i439;
import '../../features/home/inventory/domain/usecases/update_product_usecase.dart'
    as _i993;
import '../../features/home/inventory/presentation/cubit/add_product_cubit/add_product_cubit.dart'
    as _i44;
import '../../features/home/inventory/presentation/cubit/add_unit_cubit/add_unit_cubit.dart'
    as _i824;
import '../../features/home/inventory/presentation/cubit/inventory_cubit/inventory_cubit.dart'
    as _i64;
import '../../features/home/inventory/presentation/cubit/unit_cubit/unit_cubit.dart'
    as _i109;
import '../../features/home/parties/data/repository/party_repository_impl.dart'
    as _i945;
import '../../features/home/parties/domain/repositories/party_repository.dart'
    as _i556;
import '../../features/home/parties/domain/usecases/add_party_usecase.dart'
    as _i85;
import '../../features/home/parties/domain/usecases/delete_party_usecase.dart'
    as _i661;
import '../../features/home/parties/domain/usecases/get_parties_usecase.dart'
    as _i747;
import '../../features/home/parties/domain/usecases/update_party_usecase.dart'
    as _i107;
import '../../features/home/parties/presentation/cubit/add_party_cubit/add_party_cubit.dart'
    as _i893;
import '../../features/home/parties/presentation/cubit/party_cubit/party_cubit.dart'
    as _i406;
import '../../features/home/transactions/data/repository/expense_category_repository_impl.dart'
    as _i930;
import '../../features/home/transactions/data/repository/transaction_repository_impl.dart'
    as _i580;
import '../../features/home/transactions/domain/repositories/expense_category_repository.dart'
    as _i428;
import '../../features/home/transactions/domain/repositories/transaction_repository.dart'
    as _i574;
import '../../features/home/transactions/domain/usecases/add_expense_category_usecase.dart'
    as _i1034;
import '../../features/home/transactions/domain/usecases/delete_transaction_usecase.dart'
    as _i465;
import '../../features/home/transactions/domain/usecases/get_expense_categories_usecase.dart'
    as _i223;
import '../../features/home/transactions/domain/usecases/get_transaction_line_items_usecase.dart'
    as _i105;
import '../../features/home/transactions/domain/usecases/get_transactions_usecase.dart'
    as _i884;
import '../../features/home/transactions/presentation/cubit/expense_category_cubit/expense_category_cubit.dart'
    as _i472;
import '../../features/home/transactions/presentation/cubit/transaction_cubit/transaction_cubit.dart'
    as _i976;
import '../../features/organization/presentation/cubit/organization_cubit.dart'
    as _i488;
import '../../features/profile_setup/data/repository/profile_setup_repository_impl.dart'
    as _i793;
import '../../features/profile_setup/data/source/profile_setup_remote_source.dart'
    as _i883;
import '../../features/profile_setup/domain/entities/usecase/get_all_organizations_usecase.dart'
    as _i67;
import '../../features/profile_setup/domain/entities/usecase/profile_setup_usecase.dart'
    as _i653;
import '../../features/profile_setup/domain/repository/profile_setup_repository.dart'
    as _i920;
import '../../features/profile_setup/presentation/cubit/get_all_organizations_cubit/get_all_organizations_cubit.dart'
    as _i140;
import '../../features/profile_setup/presentation/cubit/profile_setup_cubit/profile_setup_cubit.dart'
    as _i543;
import '../../features/sync/domain/repositories/sync_repository.dart' as _i129;
import '../../features/sync/domain/usecases/perform_sync_usecase.dart' as _i793;
import '../../features/sync/presentation/cubit/sync_cubit/sync_cubit.dart'
    as _i368;
import '../../features/sync/presentation/service/sync_service.dart' as _i1004;
import '../../features/wallet/data/repositories/wallet_repository_impl.dart'
    as _i690;
import '../../features/wallet/domain/repositories/wallet_repository.dart'
    as _i571;
import '../../features/wallet/domain/usecases/add_wallet_usecase.dart' as _i619;
import '../../features/wallet/domain/usecases/delete_wallet_usecase.dart'
    as _i702;
import '../../features/wallet/domain/usecases/get_wallets_usecase.dart'
    as _i793;
import '../../features/wallet/domain/usecases/update_wallet_usecase.dart'
    as _i117;
import '../../features/wallet/presentation/cubit/add_wallet_cubit/add_wallet_cubit.dart'
    as _i244;
import '../../features/wallet/presentation/cubit/wallet_cubit/wallet_cubit.dart'
    as _i978;
import '../network/network_info.dart' as _i932;
import '../network/network_module.dart' as _i200;
import 'register_modules.dart' as _i8;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    final networkModule = _$NetworkModule();
    gh.factory<_i339.BankCubit>(() => registerModule.bankCubit);
    gh.factory<_i863.AddBankCubit>(() => registerModule.addBankCubit);
    gh.factory<_i368.SyncCubit>(() => registerModule.syncCubit);
    gh.factory<_i488.OrganizationCubit>(() => _i488.OrganizationCubit());
    gh.lazySingleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabaseClient);
    gh.lazySingleton<_i974.Logger>(() => registerModule.logger);
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i129.SyncRepository>(() => registerModule.syncRepository);
    gh.lazySingleton<_i793.PerformSyncUseCase>(
      () => registerModule.performSyncUseCase,
    );
    gh.lazySingleton<_i538.BankRepository>(() => registerModule.bankRepository);
    gh.lazySingleton<_i670.GetBanksUseCase>(
      () => registerModule.getBanksUseCase,
    );
    gh.lazySingleton<_i520.AddBankUseCase>(() => registerModule.addBankUseCase);
    gh.lazySingleton<_i300.UpdateBankUseCase>(
      () => registerModule.updateBankUseCase,
    );
    gh.lazySingleton<_i192.DeleteBankUseCase>(
      () => registerModule.deleteBankUseCase,
    );
    gh.lazySingleton<_i973.InternetConnectionChecker>(
      () => networkModule.connectionChecker,
    );
    gh.lazySingleton<_i556.PartyRepository>(() => _i945.PartyRepositoryImpl());
    gh.lazySingleton<_i661.DeletePartyUseCase>(
      () => _i661.DeletePartyUseCase(gh<_i556.PartyRepository>()),
    );
    gh.lazySingleton<_i107.UpdatePartyUseCase>(
      () => _i107.UpdatePartyUseCase(gh<_i556.PartyRepository>()),
    );
    gh.lazySingleton<_i85.AddPartyUseCase>(
      () => _i85.AddPartyUseCase(gh<_i556.PartyRepository>()),
    );
    gh.lazySingleton<_i747.GetPartiesUseCase>(
      () => _i747.GetPartiesUseCase(gh<_i556.PartyRepository>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.unauthenticatedDio,
      instanceName: 'un-authenticated',
    );
    gh.lazySingleton<_i275.ChequeRepository>(
      () => _i826.ChequeRepositoryImpl(),
    );
    gh.lazySingleton<_i732.DashboardRepository>(
      () => _i373.DashboardRepositoryImpl(),
    );
    gh.lazySingleton<_i883.ProfileSetupRemoteSource>(
      () => _i883.ProfileSetupRemoteSourceImpl(gh<_i974.Logger>()),
    );
    gh.factory<_i406.PartyCubit>(
      () => _i406.PartyCubit(
        gh<_i747.GetPartiesUseCase>(),
        gh<_i661.DeletePartyUseCase>(),
        gh<_i85.AddPartyUseCase>(),
      ),
    );
    gh.lazySingleton<_i648.UnitRepository>(() => _i749.UnitRepositoryImpl());
    gh.lazySingleton<_i428.ExpenseCategoryRepository>(
      () => _i930.ExpenseCategoryRepositoryImpl(),
    );
    gh.lazySingleton<_i1029.InventoryRepository>(
      () => _i109.InventoryRepositoryImpl(),
    );
    gh.lazySingleton<_i571.WalletRepository>(
      () => _i690.WalletRepositoryImpl(),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.authenticatedDio,
      instanceName: 'authenticated',
    );
    gh.lazySingleton<_i574.TransactionRepository>(
      () => _i580.TransactionRepositoryImpl(),
    );
    gh.lazySingleton<_i315.AuthRemoteSource>(
      () => _i315.AuthRemoteSourceImpl(
        gh<_i361.Dio>(instanceName: 'un-authenticated'),
        gh<_i361.Dio>(instanceName: 'authenticated'),
        gh<_i974.Logger>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i920.ProfileSetupRepository>(
      () => _i793.ProfileSetupRepositoryImpl(
        gh<_i883.ProfileSetupRemoteSource>(),
      ),
    );
    gh.lazySingleton<_i932.NetworkInfo>(
      () => _i932.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()),
    );
    gh.factory<_i893.AddPartyCubit>(
      () => _i893.AddPartyCubit(
        gh<_i85.AddPartyUseCase>(),
        gh<_i107.UpdatePartyUseCase>(),
      ),
    );
    gh.factory<_i223.GetExpenseCategoriesUseCase>(
      () => _i223.GetExpenseCategoriesUseCase(
        gh<_i428.ExpenseCategoryRepository>(),
      ),
    );
    gh.factory<_i1034.AddExpenseCategoryUseCase>(
      () => _i1034.AddExpenseCategoryUseCase(
        gh<_i428.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i1004.SyncService>(
      () => registerModule.syncService(
        gh<_i793.PerformSyncUseCase>(),
        gh<_i932.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i590.GetDashboardDataUseCase>(
      () => _i590.GetDashboardDataUseCase(gh<_i732.DashboardRepository>()),
    );
    gh.lazySingleton<_i439.GetUnitsUseCase>(
      () => _i439.GetUnitsUseCase(gh<_i648.UnitRepository>()),
    );
    gh.lazySingleton<_i37.DeleteUnitUseCase>(
      () => _i37.DeleteUnitUseCase(gh<_i648.UnitRepository>()),
    );
    gh.lazySingleton<_i746.AddUnitUseCase>(
      () => _i746.AddUnitUseCase(gh<_i648.UnitRepository>()),
    );
    gh.lazySingleton<_i271.ProcessChequeUseCase>(
      () => _i271.ProcessChequeUseCase(gh<_i275.ChequeRepository>()),
    );
    gh.lazySingleton<_i275.GetChequesUseCase>(
      () => _i275.GetChequesUseCase(gh<_i275.ChequeRepository>()),
    );
    gh.lazySingleton<_i993.UpdateProductUseCase>(
      () => _i993.UpdateProductUseCase(gh<_i1029.InventoryRepository>()),
    );
    gh.lazySingleton<_i579.DeleteProductUseCase>(
      () => _i579.DeleteProductUseCase(gh<_i1029.InventoryRepository>()),
    );
    gh.lazySingleton<_i578.GetProductsUseCase>(
      () => _i578.GetProductsUseCase(gh<_i1029.InventoryRepository>()),
    );
    gh.lazySingleton<_i409.GetProductDetailUseCase>(
      () => _i409.GetProductDetailUseCase(gh<_i1029.InventoryRepository>()),
    );
    gh.lazySingleton<_i228.AddProductUseCase>(
      () => _i228.AddProductUseCase(gh<_i1029.InventoryRepository>()),
    );
    gh.factory<_i44.AddProductCubit>(
      () => _i44.AddProductCubit(
        gh<_i228.AddProductUseCase>(),
        gh<_i993.UpdateProductUseCase>(),
      ),
    );
    gh.factory<_i109.UnitCubit>(
      () => _i109.UnitCubit(
        gh<_i439.GetUnitsUseCase>(),
        gh<_i37.DeleteUnitUseCase>(),
      ),
    );
    gh.factory<_i138.ChequeCubit>(
      () => _i138.ChequeCubit(
        gh<_i275.GetChequesUseCase>(),
        gh<_i271.ProcessChequeUseCase>(),
      ),
    );
    gh.lazySingleton<_i702.DeleteWalletUseCase>(
      () => _i702.DeleteWalletUseCase(gh<_i571.WalletRepository>()),
    );
    gh.lazySingleton<_i117.UpdateWalletUseCase>(
      () => _i117.UpdateWalletUseCase(gh<_i571.WalletRepository>()),
    );
    gh.lazySingleton<_i619.AddWalletUseCase>(
      () => _i619.AddWalletUseCase(gh<_i571.WalletRepository>()),
    );
    gh.lazySingleton<_i793.GetWalletsUseCase>(
      () => _i793.GetWalletsUseCase(gh<_i571.WalletRepository>()),
    );
    gh.lazySingleton<_i884.GetTransactionsUseCase>(
      () => _i884.GetTransactionsUseCase(gh<_i574.TransactionRepository>()),
    );
    gh.lazySingleton<_i465.DeleteTransactionUseCase>(
      () => _i465.DeleteTransactionUseCase(gh<_i574.TransactionRepository>()),
    );
    gh.lazySingleton<_i105.GetTransactionLineItemsUseCase>(
      () => _i105.GetTransactionLineItemsUseCase(
        gh<_i574.TransactionRepository>(),
      ),
    );
    gh.factory<_i824.AddUnitCubit>(
      () => _i824.AddUnitCubit(gh<_i746.AddUnitUseCase>()),
    );
    gh.factory<_i64.InventoryCubit>(
      () => _i64.InventoryCubit(
        gh<_i578.GetProductsUseCase>(),
        gh<_i579.DeleteProductUseCase>(),
      ),
    );
    gh.factory<_i978.WalletCubit>(
      () => _i978.WalletCubit(
        gh<_i793.GetWalletsUseCase>(),
        gh<_i702.DeleteWalletUseCase>(),
      ),
    );
    gh.lazySingleton<_i961.AuthRepository>(
      () => _i409.AuthRepositoryImpl(
        gh<_i315.AuthRemoteSource>(),
        gh<_i932.NetworkInfo>(),
      ),
    );
    gh.factory<_i472.ExpenseCategoryCubit>(
      () => _i472.ExpenseCategoryCubit(
        gh<_i223.GetExpenseCategoriesUseCase>(),
        gh<_i1034.AddExpenseCategoryUseCase>(),
      ),
    );
    gh.factory<_i42.DashboardCubit>(
      () => _i42.DashboardCubit(gh<_i590.GetDashboardDataUseCase>()),
    );
    gh.lazySingleton<_i653.ProfileSetupUseCase>(
      () => _i653.ProfileSetupUseCase(gh<_i920.ProfileSetupRepository>()),
    );
    gh.lazySingleton<_i67.GetAllOrganizationsUseCase>(
      () => _i67.GetAllOrganizationsUseCase(gh<_i920.ProfileSetupRepository>()),
    );
    gh.factory<_i976.TransactionCubit>(
      () => _i976.TransactionCubit(
        gh<_i884.GetTransactionsUseCase>(),
        gh<_i105.GetTransactionLineItemsUseCase>(),
        gh<_i465.DeleteTransactionUseCase>(),
      ),
    );
    gh.factory<_i140.GetAllOrganizationsCubit>(
      () =>
          _i140.GetAllOrganizationsCubit(gh<_i67.GetAllOrganizationsUseCase>()),
    );
    gh.lazySingleton<_i281.LoginUseCase>(
      () => _i281.LoginUseCase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i477.SendOrResendOtpUseCase>(
      () => _i477.SendOrResendOtpUseCase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i541.FetchDbUseCase>(
      () => _i541.FetchDbUseCase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i706.VerifyOtpUseCase>(
      () => _i706.VerifyOtpUseCase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i812.LogoutUseCase>(
      () => _i812.LogoutUseCase(gh<_i961.AuthRepository>()),
    );
    gh.factory<_i428.FetchDbCubit>(
      () => _i428.FetchDbCubit(gh<_i541.FetchDbUseCase>()),
    );
    gh.factory<_i244.AddWalletCubit>(
      () => _i244.AddWalletCubit(
        gh<_i619.AddWalletUseCase>(),
        gh<_i117.UpdateWalletUseCase>(),
      ),
    );
    gh.factory<_i187.LogoutCubit>(
      () => _i187.LogoutCubit(gh<_i812.LogoutUseCase>()),
    );
    gh.factory<_i543.ProfileSetupCubit>(
      () => _i543.ProfileSetupCubit(gh<_i653.ProfileSetupUseCase>()),
    );
    gh.factory<_i153.LoginCubit>(
      () => _i153.LoginCubit(gh<_i281.LoginUseCase>()),
    );
    gh.factory<_i619.SendResendOtpCubit>(
      () => _i619.SendResendOtpCubit(gh<_i477.SendOrResendOtpUseCase>()),
    );
    gh.factory<_i582.VerifyOtpCubit>(
      () => _i582.VerifyOtpCubit(gh<_i706.VerifyOtpUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i8.RegisterModule {}

class _$NetworkModule extends _i200.NetworkModule {}
