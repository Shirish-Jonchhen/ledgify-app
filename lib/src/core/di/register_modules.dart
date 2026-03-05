import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/src/adapters/io_adapter.dart';
import 'package:dio_http_formatter/dio_http_formatter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:injectable/injectable.dart';
import 'package:ledgify/src/features/bank/data/repositories/bank_repository_impl.dart';
import 'package:ledgify/src/features/bank/domain/repositories/bank_repository.dart';
import 'package:ledgify/src/features/bank/domain/usecases/add_bank_usecase.dart';
import 'package:ledgify/src/features/bank/domain/usecases/delete_bank_usecase.dart';
import 'package:ledgify/src/features/bank/domain/usecases/update_bank_usecase.dart';
import 'package:ledgify/src/features/bank/domain/usecases/get_banks_usecase.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/add_bank_cubit/add_bank_cubit.dart';
import 'package:ledgify/src/features/bank/presentation/cubit/bank_cubit/bank_cubit.dart';
import 'package:ledgify/src/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:ledgify/src/features/sync/domain/repositories/sync_repository.dart';
import 'package:ledgify/src/features/sync/domain/usecases/perform_sync_usecase.dart';
import 'package:ledgify/src/features/sync/presentation/cubit/sync_cubit/sync_cubit.dart';
import 'package:ledgify/src/features/sync/presentation/service/sync_service.dart';
import 'package:logger/logger.dart';
import '../helper/storage_helper.dart';
import '../network/network_info.dart';
import '../secret/env.dart';

import 'injection.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  @lazySingleton
  SupabaseClient get supabaseClient => Supabase.instance.client;

  @lazySingleton
  Logger get logger => Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      // number of method calls to be displayed
      errorMethodCount: 8,
      // number of method calls if stacktrace is provided
      lineLength: 60,
      // width of the output
      colors: true,
      // Colorful log messages
      printEmojis: true,
      // Print an emoji for each log message
      printTime: true, // Should each log print contain a timestamp
    ),
  );
  @lazySingleton
  Dio get dio => Dio();

  // @lazySingleton
  // FlutterSecureStorage get storage => const FlutterSecureStorage(
  //   iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  //   aOptions: AndroidOptions(encryptedSharedPreferences: true),
  // );
  //
  // @lazySingleton
  // StorageHelper get storageHelper => StorageHelper(storage);

  @Named('authenticated')
  @lazySingleton
  Dio get authenticatedDio =>
      Dio(
          BaseOptions(
            // baseUrl: 'https://rknlws6b-7000.inc1.devtunnels.ms/',
            baseUrl: BASE_URL,
            // baseUrl: 'https://hardwarepasalapi.checkmysite.live/api/',
            receiveTimeout: Duration(minutes: 2),
            connectTimeout: Duration(minutes: 2),
            responseType: ResponseType.json,
            headers: <String, dynamic>{
              'Accept': 'application/json',
              'Content-Type': 'application/json',
              'apikey': SUPABASE_ANON_KEY,
            },
          ),
        )
        ..interceptors.addAll([
          HttpFormatter(),
          LogInterceptor(),
          QueuedInterceptorsWrapper(
            onRequest: (options, handler) async {
              final token = await StorageHelper.getToken();
              // final token ='eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYmZkMWQ5ZDU3NmZjNmRhNWNkYzVkNzI2NWViMTNkODdmZDM1OWViNzE0MTRlMjE4NjE5NzNmZDU0ODYwMTY1YWI1MzE0ODEzOTc0YWFiNDUiLCJpYXQiOjE3MTk0ODA3ODUuNzA3OTQ3LCJuYmYiOjE3MTk0ODA3ODUuNzA3OTQ4LCJleHAiOjE3NTEwMTY3ODUuNzA2NDk1LCJzdWIiOiI0MjciLCJzY29wZXMiOltdfQ.GQZ95kAogejF1HHhgYICQjhZlZujUzsfXAb_V26HTXgek8w7FQYaPrQU5u8dSYdX3U30vHr20cC04A_jA8N170PgeHO_fg4R8LtPHQxjuVL-lZPT7yPwvw_03hgUsSq3HyoBWH4FR_PnS7pzkGT_kCfVfNceptsf5ypm1MNVO36HZFThBvdCHIqrHoUG4Up9-O6OWzD8jNisraZwSrLiaF45quV6a9mqBGpmE3OcnXTNuRBqyWJMXQFPWyxurMnC3CuDoVn3nfTGi_tqADsspRM3ZmqiDGLoYgUGJ-8oQVUyuaORXQo_C-MIpnKUvHPboBPdddeq0YYX2L4nN-7EQOLu3E2uPAC_A1ZkzgMQdE08dkBAPeVnFPVjNk2KJQn0zlTnVG3NoA5211b_MJajDEQuK2-sDqAlJVGzFj-w7_AP5zcvDUSKECEpK90IsvO6hy5bG5iBMBBqRP7uMETROd1Isph7WtRez3um_lzP-MfoZxUW0KeM1NJ7QlJ_Goa6HrYYlpGGwoQ4h_swhCi_jjYVyeXYf6rRFyKyk5CYDN3Y2ypsZ8poqYGJJi3p4tmWTstI1K3k87XJinabZRCqYpImvYgwbHPdBfyf96LHcBCdCvbWP0CpjDoFTY36kw2bPf5gwm3JnP6wQxbkHQdTe_b4M44Yqhu-6GIft74xTTE';
              try {
                print("bearer token is 12341234");
                logger.i('bearer token is ' + token!);
                options.headers.addAll(<String, dynamic>{
                  'Authorization': 'Bearer $token',
                });
                handler.next(options);
              } on DioError catch (e) {
                print("Bearer token flutter");
                handler.reject(e);
              }
            },
            onError: (error, handler) async {
              handler.reject(error);
            },
          ),
        ])
        ..httpClientAdapter = CustomHttpClientAdapter();

  @Named('un-authenticated')
  @lazySingleton
  Dio get unauthenticatedDio =>
      Dio(
          BaseOptions(
            baseUrl: BASE_URL,
            receiveTimeout: Duration(minutes: 2),
            connectTimeout: Duration(minutes: 2),
            responseType: ResponseType.json,
            headers: <String, dynamic>{
              'Accept': 'application/json',
              'Content-Type': 'application/json',
              'apikey': SUPABASE_ANON_KEY,
              'Authorization': 'Bearer $SUPABASE_ANON_KEY',
            },
          ),
        )
        ..interceptors.addAll([
          HttpFormatter(),
          LogInterceptor(),
          QueuedInterceptorsWrapper(
            onRequest: (options, handler) async {
              handler.next(options);
            },
          ),
        ])
        ..httpClientAdapter = CustomHttpClientAdapter();

  //
  // @Named('khalti')
  // @lazySingleton
  // Dio get khaltiDio => Dio(
  //   BaseOptions(
  //     baseUrl: KHALTI_URL,
  //     receiveTimeout: Duration(minutes: 2),
  //     connectTimeout: Duration(minutes: 2),
  //     responseType: ResponseType.json,
  //     headers: <String, dynamic>{
  //       'Accept': 'application/json',
  //       'Content-Type': 'application/json',
  //       'Authorization': 'Key $KHALTI_SECRET_KEY',
  //     },
  //   ),
  // )
  //   ..interceptors.addAll(
  //     [
  //       HttpFormatter(
  //         loggingFilter:(request, response, error) => true,
  //       ),
  //       LogInterceptor(),
  //       QueuedInterceptorsWrapper(
  //         onRequest: (options, handler) async {
  //           final token = Supabase.instance.client.auth.currentSession!.accessToken;
  //           try {
  //             print("bearer token is 12341234");
  //             logger.i('bearer token is ' + token!);
  //             options.headers.addAll(<String, dynamic>{
  //               'Authorization': 'Key $KHALTI_SECRET_KEY',
  //             });
  //             handler.next(options);
  //           } on DioError catch (e) {
  //             print("Bearer token flutter");
  //             handler.reject(e);
  //           }
  //         },
  //         onError: (DioException error, handler) {
  //           if (error.type == DioExceptionType.connectionTimeout ||
  //               error.type == DioExceptionType.receiveTimeout) {
  //             handler.reject(
  //               DioException(
  //                 requestOptions: error.requestOptions,
  //                 error: AppException(message: "Request timed out. Please try again."),
  //                 type: error.type,
  //               ),
  //             );
  //           } else {
  //             handler.next(error);
  //           }
  //         },
  //       ),
  //     ],
  //   )
  //   ..httpClientAdapter = CustomHttpClientAdapter();

  @lazySingleton
  SyncRepository get syncRepository => SyncRepositoryImpl(authenticatedDio);

  @lazySingleton
  PerformSyncUseCase get performSyncUseCase =>
      PerformSyncUseCase(syncRepository);

  @lazySingleton
  SyncService syncService(
    PerformSyncUseCase performSyncUseCase,
    NetworkInfo networkInfo,
  ) => SyncService(performSyncUseCase, networkInfo);

  @lazySingleton
  BankRepository get bankRepository => BankRepositoryImpl();

  @lazySingleton
  GetBanksUseCase get getBanksUseCase => GetBanksUseCase(bankRepository);

  @lazySingleton
  AddBankUseCase get addBankUseCase => AddBankUseCase(bankRepository);

  @lazySingleton
  UpdateBankUseCase get updateBankUseCase => UpdateBankUseCase(bankRepository);

  @lazySingleton
  DeleteBankUseCase get deleteBankUseCase => DeleteBankUseCase(bankRepository);

  @factory
  BankCubit get bankCubit => BankCubit(getBanksUseCase, deleteBankUseCase);

  @factory
  AddBankCubit get addBankCubit =>
      AddBankCubit(addBankUseCase, updateBankUseCase);

  @factory
  SyncCubit get syncCubit => SyncCubit(performSyncUseCase);
}

class CustomHttpClientAdapter extends DefaultHttpClientAdapter {
  @override
  OnHttpClientCreate? onHttpClientCreate = (client) {
    client.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;
    return client;
  };
}
