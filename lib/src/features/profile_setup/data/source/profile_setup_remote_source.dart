import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/api_response/api_response.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:ledgify/src/core/utils/session_manager.dart';
import 'package:ledgify/src/features/auth/data/model/auth_response/auth_response.dart';
import 'package:ledgify/src/core/di/injection.dart';
import 'package:ledgify/src/features/sync/presentation/service/sync_service.dart';
import 'package:logger/logger.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/databse_repositories/organization_repository.dart';
import '../../../../core/databse_repositories/user_repository.dart';
import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/helper/database_helper.dart';

abstract class ProfileSetupRemoteSource {
  Future<ApiResponse<bool>> setUpProfile({
    required String name,
    required String companyName,
  });

  Future<ApiResponse<List<Organization>>> getAllOrganizations();
}

@LazySingleton(as: ProfileSetupRemoteSource)
class ProfileSetupRemoteSourceImpl extends ProfileSetupRemoteSource {
  ProfileSetupRemoteSourceImpl(this._logger);

  final Logger _logger;

  @override
  Future<ApiResponse<bool>> setUpProfile({
    required String name,
    required String companyName,
  }) async {
    try {
      final userRepo = UserRepository();
      final orgRepo = OrganizationRepository();

      final String? userId = await StorageHelper.getUserId;
      final String? orgId = await StorageHelper.getCompanyId;

      bool success = await DatabaseHelper.runTransaction((txn) async {
        // ✅ Update user name
        final userUpdated = await userRepo.updateUser(userId ?? "", {
          'name': name,
        }, txn: txn);

        // ✅ Update organization name
        final orgUpdated = await orgRepo.updateOrganization(orgId ?? "", {
          'name': companyName,
        }, txn: txn);

        // ✅ If either fails → rollback
        if (!userUpdated || !orgUpdated) {
          throw AppException(message: "Transaction failed — rolling back");
        }

        return true;
      });

      if (success) {
        // ✅ Trigger sync to update live DB immediately as requested
        try {
          final syncService = getIt<SyncService>();
          await syncService.triggerSync();
        } catch (e) {
          _logger.w("Optional sync after profile setup failed: $e");
          // We still return true because local setup succeeded
        }
      }

      return ApiResponse(data: success, message: "User profile setup complete");
    } catch (e, s) {
      _logger.e("Error in setUpProfile", error: e, stackTrace: s);
      throw AppException(message: e.toString());
    }
  }

  @override
  Future<ApiResponse<List<Organization>>> getAllOrganizations() async {
    try {
      final orgRepo = OrganizationRepository();
      List<Map<String, dynamic>> organizationsMap = await orgRepo
          .getAllOrganizations();
      List<Organization> organizations = [];

      for (Map<String, dynamic> element in organizationsMap) {
        organizations.add(Organization.fromJson(element));
      }

      return ApiResponse(
        data: organizations,
        message: "User profile setup complete",
      );
    } catch (e, s) {
      _logger.e("Error in setUpProfile", error: e, stackTrace: s);
      throw AppException(message: e.toString());
    }
  }
}
